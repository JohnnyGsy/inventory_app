class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  belongs_to :office

  # 0 - обычный пользователь, 1 - администратор (главный офис)
  enum :role, { user: 0, admin: 1 }
end
