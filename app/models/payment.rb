class Payment < ApplicationRecord
  belongs_to :loan

  validates :amount,  presence: true, numericality: { greater_than: 0 }
  validates :paid_on, presence: true
  validate  :does_not_exceed_balance

  private

  def does_not_exceed_balance
    return if amount.blank? || loan.blank?

    available = loan.balance + (amount_was || 0)
    errors.add(:amount, "excede el saldo pendiente") if amount > available
  end
end
