# frozen_string_literal: true

class Ability
  include CanCan::Ability

  def initialize(user)
    user ||= User.new # guest user

    # --- Public permissions ---
    can :read, :all

    # Return if user is a guest
    return unless user.persisted?

    # --- Logged-in user (Member) permissions ---
    can :create, Discovery # Only Discovery for now
    can [:update, :destroy], Discovery, user_id: user.id

    # Return if user is just a member
    return unless user.moderator? || user.admin?

    # --- Moderator permissions (also applies to Admin) ---
    can :manage, Discovery # Can edit/delete anyone's discovery

    # Return if user is an admin
    return unless user.admin?

    # --- Admin permissions ---
    can :manage, :all
  end
end
