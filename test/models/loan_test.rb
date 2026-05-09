require "test_helper"

class LoanTest < ActiveSupport::TestCase
  setup do
    @vladi = users(:vladi)
    @vladi_loan = loans(:vladi_loan)
    @ana_paid_loan = loans(:ana_paid_loan)
  end

  test "calculates total_amount with flat interest on create" do
    loan = Loan.create!(user: @vladi, principal: 5000, monthly_interest_rate: 0.03, term_months: 12, disbursed_on: Date.current)
    assert_equal 6800.00, loan.total_amount
  end

  test "tracks balance and paid status" do
    assert_equal 800.00, @vladi_loan.total_paid
    assert_equal 6000.00, @vladi_loan.balance
    assert_not @vladi_loan.paid?
  end

  test "active and paid scopes partition loans by balance" do
    assert_includes Loan.active, @vladi_loan
    assert_includes Loan.paid,   @ana_paid_loan
    assert_not_includes Loan.active, @ana_paid_loan
  end
end
