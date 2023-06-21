class CameraPolicy < ApplicationPolicy
  class Scope < Scope
    # NOTE: Be explicit about which records you allow access to!
    def resolve
      scope.where.not(user_id: user.id)
    end

  end

  def index?
    false

  end

  def show?
    true
  end

  def new?
    create?
  end


  def create?
    true
  end


  def edit?
    update?
  end

  def update?
    record.user == user
  end

  def destroy?
    record.user == user
  end



end
