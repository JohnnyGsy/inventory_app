class ItemPolicy < ApplicationPolicy
  class Scope < Scope
    def resolve
      # Якщо користувач з головного підрозділу — бачить усі предмети в системі
      if user.unit.main?
        scope.all
      else
        # Якщо з філії — бачить тільки предмети свого підрозділу
        scope.where(unit_id: user.unit_id)
      end
    end
  end

  def show?
    # Дозволено, якщо це предмет підрозділу користувача АБО користувач з головного офісу
    user.unit.main? || record.unit_id == user.unit_id
  end

  def create?
    # Створювати предмети можуть усі авторизовані користувачі (для свого підрозділу)
    true
  end

  def new?
    create?
  end

  def update?
    # Редагувати може головний офіс АБО працівник того підрозділу, якому належить предмет
    user.unit.main? || record.unit_id == user.unit_id
  end

  def edit?
    update?
  end

  def destroy?
    # Видаляти майно може тільки головний офіс або адміністратор підрозділу
    # (Тут можна додати додаткову перевірку на роль user.admin?)
    user.unit.main? || record.unit_id == user.unit_id
  end
end