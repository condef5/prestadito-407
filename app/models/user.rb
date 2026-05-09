class User < ApplicationRecord
  has_many :loans, dependent: :destroy
  has_many :payments, through: :loans

  validates :name, presence: true

  def outstanding_balance
    loans.sum(&:balance)
  end
end
