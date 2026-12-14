class User < ApplicationRecord
  has_one_attached :avatar

  validates :name, :presence => true
  validates :age, inclusion: { in: 3..75 }
  validate :avatar_is_an_image_under_size_limit

  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :trackable, :validatable

  private

  def avatar_is_an_image_under_size_limit
    return unless avatar.attached?

    unless %w[image/jpeg image/png image/gif image/webp].include?(avatar.blob.content_type)
      errors.add(:avatar, "must be a JPEG, PNG, GIF, or WebP image")
    end

    if avatar.blob.byte_size > 5.megabytes
      errors.add(:avatar, "must be smaller than 5 MB")
    end
  end
end
