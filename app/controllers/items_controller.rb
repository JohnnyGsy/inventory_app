class ItemsController < ApplicationController
  # Исправляем: ограничиваем выполнение set_item только теми методами, где ID обязателен
  before_action :set_item, only: [:show, :edit, :update, :destroy]

  def index
    @items = policy_scope(Item)
  end

  def show
    authorize @item
  end

  def new
    @item = current_user.office.items.build
    authorize @item
  end

  def create
    @item = current_user.office.items.build(item_params)
    authorize @item

    if @item.save
      redirect_to @item, notice: "Предмет успешно добавлен."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    authorize @item
  end

  def update
    authorize @item
    if @item.update(item_params)
      redirect_to @item, notice: "Данные обновлены."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    authorize @item
    @item.destroy
    redirect_to items_url, notice: "Предмет удален."
  end

  private

  def set_item
    @item = Item.find(params[:id])
  end

  def item_params
    parsed_params = params.require(:item).permit(:name, :description, :serial_number)
    
    # Обработка JSON для динамических параметров
    if params[:item][:custom_properties].present?
      begin
        parsed_params[:custom_properties] = JSON.parse(params[:item][:custom_properties])
      rescue JSON::ParserError
        parsed_params[:custom_properties] = {}
      end
    end
    
    parsed_params
  end
end