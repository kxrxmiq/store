class Store::ProductsController < Store::BaseController
  before_action :set_product, only: %i[ show edit update destroy ]

  def index
    @products = Product.all
  end

  def show
  end

  def new
    result = Operations::Product::Create.call
    @form = result["contract.default"]
    @product = result[:model]
  end

  def create
    result = Operations::Product::Create.call(params: product_params)

    if result.success?
      redirect_to store_product_path(result[:model]), notice: "Product created successfully!"
    else
      @form = result["contract.default"]
      @product = result[:model]
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    result = Operations::Product::Update.call(params: { id: @product.id })
    @form = result["contract.default"]
  end

  def update
    result = Operations::Product::Update.(
      id: @product.id,
      params: product_params
    )

    if result.success?
      redirect_to store_product_path(result[:model]), notice: "Product updated successfully!"
    else
      @form = result["contract.default"]
      render :edit, status: :unprocessable_entity
    end
  end


  def destroy
    @product.destroy
    redirect_to store_products_path
  end

  private
    def set_product
      @product = Product.find(params[:id])
    end

    def product_params
      params.expect(product: [ :name, :description, :featured_image, :inventory_count ])
    end
end
