# app/models/loan.rb
class Loan < ApplicationRecord
  belongs_to :user
  has_many :payments, dependent: :destroy

  validates :principal,             presence: true, numericality: { greater_than: 0 }
  validates :monthly_interest_rate, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :term_months,           presence: true, numericality: { greater_than: 0, only_integer: true }
  validates :disbursed_on,          presence: true

  before_validation :calculate_total_amount, on: :create

  scope :active, -> { where("total_amount > (SELECT COALESCE(SUM(amount), 0) FROM payments WHERE payments.loan_id = loans.id)") }
  scope :paid,   -> { where("total_amount <= (SELECT COALESCE(SUM(amount), 0) FROM payments WHERE payments.loan_id = loans.id)") }

  def total_paid
    payments.sum(:amount)
  end

  def balance
    total_amount - total_paid
  end

  def paid?
    balance <= 0
  end

  private

  def calculate_total_amount
    return if principal.blank? || monthly_interest_rate.blank? || term_months.blank?

    self.total_amount = principal + (principal * monthly_interest_rate * term_months)
  end
end
