class Item < ApplicationRecord
  # Зв'язок з підрозділом
  belongs_to :unit

  # Валідації
  validates :name, presence: true
  validates :serial_number, presence: true

  # Метод для зручного відображення JSON властивостей
  def property(key)
    custom_properties[key.to_s]
  end
end