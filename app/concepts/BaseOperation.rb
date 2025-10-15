# frozen_string_literal: true

# Базовый класс операций
class BaseOperation < Trailblazer::Operation
    # Меотд для создание объекта ошибок результата вложенных опреаций
  #
  # @param result [Trailblazer::Operation::Railway::Result] Результат операции
  #
  # @return [Hash]
  #
  # @example BaseOperation.new.build_model_errors_message(result)
  #
  # @example_return { 'project' => { name: ["не может быть пустым"] } }
  def build_model_errors_message(result)
    { errors: { result[:model].class.name.demodulize.underscore => result.errors.messages } }
  end

  # Метод для загрузки шага из кеша
  #
  # @param context [Hash] контекст операции
  # @param params [Hash] параметры операции
  # @param user [User] модель пользователя
  # @param ** [Hash] остальные параметры
  #
  # @return [Boolean]
  #
  # @example_return true

  # Обработка результата выполнения операций
  #
  # @param result [Trailblazer::Operation::Railway::Result] Результат операции
  # @param context [Hash] контекст операции
  # @param success [Proc, nil] колбэк для успешного выполнения операции
  # @param failure [Proc, nil] колбэк для неуспешного выполнения операции
  #
  # @return [Boolean] true если операция успешна, false в противном случае
  #
  # @example process_operation_result(result, context,
  #     success: ->(op_result, op_context) { Rails.logger.info("Success: #{op_result}") },
  #     failure: ->(op_result, op_context) { Rails.logger.error("Failed: #{op_result.errors}") }
  #   )
  #
  # @example_return true
  def process_operation_result(result, context, success: nil, failure: nil)
    if result.success?
      success&.call(result, context)

      return true
    end

    failure&.call(result, context)
    context[:errors] = build_model_errors_message(result) unless failure

    false
  end

  # Удаление предыдущих задач для отправки финального сообщения пользователю
  #
  # @param context [Hash] контекст операции
  # @param user [User] модель пользователя
  # @param telegram_id [String] идентификатор Telegram
  # @param ** [Hash] остальные параметры
  #
  # @return [Boolean]
  #
  # @example_return true
  def remove_previous_jobs(_context, user:, telegram_id:, **)
    return true if not_message_processing?(user, telegram_id)

    # Отменяем все предыдущие задачи для этого пользователя
    jobs = SolidQueue::Job.where(class_name: 'Telegram::BotDelayedAnswerJob').select do |job|
      args = job.arguments['arguments'][0]

      job.status == :scheduled &&
        args.is_a?(Hash) &&
        args['user_id'] == user.id &&
        args['telegram_id'] == telegram_id
    end

    jobs.each(&:discard)

    true
  end

  # Перехват управления при ошибке, чтобы в конце работы trailblazer был вывод ошибок сообщения
  #
  # @param _ctx [Trailblazer::Context::Container] контекст вызова
  # @param model [Object] модель для валидации
  # @param ** [Hash] остальные параметры
  #
  # @return [Boolean]
  #
  # @example BaseOperation.new.handle_errors({}, model: model)
  #
  # @example_return true
  def handle_errors(_ctx, model:, **)
    model.valid?
  end
  # Перехват управления при ошибке для Telegram, чтобы в конце работы trailblazer был вывод ошибок сообщения
  #
  # @param context [Hash] контекст операции
  # @param user [User, nil] модель пользователя
  # @param ** [Hash] остальные параметры
  #
  # @return [Boolean]
  #
  # @example BaseOperation.new.handle_errors_telegram(context, user: user)
  #
  # @example_return true
  def handle_errors_telegram(context, user: nil, **)
    return true if context[:text].present?

    text = if user.blank?
             I18n.t('telegram.not_authorized')
           else
             I18n.t('telegram.check_sended_data')
           end

    context[:text] = text

    true
  end
  # Проверка ожидаем ли мы сообщения от пользователя
  #
  # @param user [User] модель пользователя
  # @param telegram_id [String] идентификатор Telegram
  #
  # @return [Boolean]
  #
  # @example BaseOperation.new.not_message_processing?(user, telegram_id)
  #
  # @example_return true
  def not_message_processing?(user, telegram_id)
    current_step = get_cache("telegram:#{telegram_id}")&.[](:step)

    user.blank? || %i[wait_message select_space select_project select_speakers].exclude?(current_step)
  end

  # Метод для назначения роли владельца пространства пользователю
  #
  # @param context [Hash] контекст операции
  # @param user [User] модель пользователя
  # @param ** [Hash] остальные параметры
  #
  # @return [Boolean]
  #
  # @example Operations::Spaces::CreateTelegram.new.add_space_ownership_to_user(context, user: user)
  #
  # @example_return true
  def add_space_ownership_to_user(context, user:, **)
    space = context[:model]

    return true if space.blank? || user.blank?

    RoleAssignment.create(user:, role: Role.find_by(name: :owner), resource: space, space_id: space.id)

    true
  end
end