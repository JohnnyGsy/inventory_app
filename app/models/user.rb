class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  # Зв'язок з підрозділом (раніше був :office)
  belongs_to :unit

  # Швидка перевірка, чи належить користувач до головного офісу
  delegate :main?, to: :unit, allow_nil: true
end
