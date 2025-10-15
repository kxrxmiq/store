# frozen_string_literal: true

require 'reform/form/dry'

# Базовый класс операций
class BaseForm < Reform::Form
  feature Reform::Form::Dry

  # Модуль типов для DryRb
  module Types
    include Dry.Types()

    # Класс типов файлов
    class FileType < Dry::Types::Nominal
      ALLOWED = [ActionDispatch::Http::UploadedFile, Rack::Test::UploadedFile, ActiveStorage::Blob, ::File].freeze
      # Метод валидации типа файла
      #
      # @param value [Object] значение для валидации
      #
      # @return [Boolean] результат валидации
      #
      # @example FileType.new.valid?(ActionDispatch::Http::UploadedFile.new)
      #
      # @example_return true
      def valid?(value)
        return true if value.blank?

        ALLOWED.any? { |klass| value.is_a?(klass) }
      end

      # Метод вызова типа файла
      #
      # @param value [Object] значение для обработки
      #
      # @return [Object] обработанное значение
      #
      # @example FileType.new.call(ActionDispatch::Http::UploadedFile.new)
      #
      # @example_return file_object
      def call(value)
        value
      end
    end

    File = FileType.new(::Object)
    UUID = Dry.Types::String.constrained(format: /^[\d\w]{8}-[\d\w]{4}-[\d\w]{4}-[\d\w]{4}-[\d\w]{12}$/)
    EmailString = Dry.Types::String.constrained(format: URI::MailTo::EMAIL_REGEXP)
  end

  class << self
    # Defines a normalizing setter for the given attribute.
    # Example: normalizes :email, with: :normalize_email
    def normalizes(attribute_name, with:)
      define_method("#{attribute_name}=") do |value|
        normalized = value.nil? ? nil : send(with, value)
        super(normalized)
      end
    end
  end
end
