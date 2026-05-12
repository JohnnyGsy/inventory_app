class ItemsController < ApplicationController
  before_action :set_item, only: [:show, :edit, :update, :destroy]

  # Перегляд списку предметів
  def index
    @items = policy_scope(Item)
  end

  # Детальна сторінка предмета
  def show
    authorize @item
  end

  # Форма створення нового предмета
  def new
    @item = current_user.unit.items.build
    authorize @item
  end

  # Збереження нового предмета в базі
  def create
    @item = current_user.unit.items.build(item_params)
    authorize @item

    if @item.save
      redirect_to @item, notice: "Предмет успішно додано до підрозділу."
    else
      render :new, status: :unprocessable_entity
    end
  end

  
  # Форма редагування предмета
  def edit
    authorize @item
  end

  # Збереження змін у предметі
  def update
    authorize @item
    if @item.update(item_params)
      redirect_to @item, notice: "Інформацію про предмет оновлено."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # Видалення предмета
  def destroy
    authorize @item
    @item.destroy
    redirect_to items_url, notice: "Предмет успішно видалено з обліку."
  end

  private

  
  # Пошук предмета в базі перед діями show, edit, update, destroy
  def set_item
    @item = Item.find(params[:id])
  end

  # Дозволені параметри для форми
  def item_params
    # Оскільки ми змінили структуру, переконуємося, що приймаємо назву, опис, серійний номер та JSON
    params.require(:item).permit(:name, :description, :serial_number, :custom_properties)
  end
end