class User < ApplicationRecord
  validates :name, :presence => true
  validates :age, inclusion: { in: 3..75 }

  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :trackable, :validatable


end
