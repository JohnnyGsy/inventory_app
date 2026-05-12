class ItemPolicy < ApplicationPolicy
  # Кто какие предметы видит в списке
  class Scope < Scope
    def resolve
      if user.admin? && user.office.main_office?
        scope.all # Главный офис видит всё
      else
        scope.where(office: user.office) # Филиал видит только своё
      end
    end
  end

  def show?
    true # Посмотреть детали может любой авторизованный
  end

  def create?
    true # Создавать могут все
  end

  def update?
    # РЕДАКТИРОВАНИЕ: только если пользователь админ из главного офиса
    user.admin? && user.office.main_office?
  end

  def destroy?
    update? # Удаление разрешим тем же, кто может редактировать
  end
end
