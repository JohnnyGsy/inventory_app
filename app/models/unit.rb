class Unit < ApplicationRecord
    has_many :users
    has_many :items, dependent: :destroy

    # 0 - звичайний, 1 - головний
    enum :unit_type, { branch: 0, main: 1 }

    validates :name, presence: true
end
