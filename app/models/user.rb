class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  # Validation for role
  validates :role, presence: true, inclusion: { in: %w(member moderator admin) }

  # Set default role for new users
  after_initialize :set_default_role, if: :new_record?

  def set_default_role
    self.role ||= 'member'
  end

  has_many :comments, dependent: :destroy
  has_many :ratings, dependent: :destroy

  # Helper methods to check roles
  def member?
    role == 'member'
  end

  def moderator?
    role == 'moderator'
  end

  def admin?
    role == 'admin'
  end
end
