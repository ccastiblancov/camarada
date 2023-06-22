class CameraPolicy < ApplicationPolicy
  class Scope < Scope
    # NOTE: Be explicit about which records you allow access to!
    def resolve
      scope.where.not(user_id: user.id)
      # user_cameras = scope.where(user_id: user.id)
      # [cameras, user_cameras]

    end

  end

  def my_cameras?
    user.present?
  end

  def my_cameras
    my_cameras?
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
