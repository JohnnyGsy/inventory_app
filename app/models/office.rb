class Office < ApplicationRecord
    has_many :users
    has_many :items, dependent: :destroy

    # 0 - обычный филиал, 1 - главный офис
    enum :office_type, { branch_office: 0, main_office: 1 }

    validates :name, presence: true
end
