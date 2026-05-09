require "test_helper"

class PaymentTest < ActiveSupport::TestCase
  setup do
    @vladi_loan    = loans(:vladi_loan)
    @ana_paid_loan = loans(:ana_paid_loan)
  end

  test "rejects payment exceeding remaining balance" do
    payment = Payment.new(loan: @vladi_loan, amount: 7000, paid_on: Date.current)

    assert_not payment.valid?
    assert_includes payment.errors[:amount], "excede el saldo pendiente"
  end

  test "accepts payment up to remaining balance" do
    assert Payment.new(loan: @vladi_loan, amount: @vladi_loan.balance, paid_on: Date.current).valid?
  end

  test "creating a payment reduces the loan balance" do
    payment_amount = 200
    expected_balance = @vladi_loan.balance - payment_amount

    @vladi_loan.payments.create!(amount: payment_amount, paid_on: Date.current)

    assert_equal expected_balance, @vladi_loan.balance
  end

  test "successive partial payments accumulate against the balance" do
    first_payment  = 1000
    second_payment = 2000
    previous_paid  = @vladi_loan.total_paid

    @vladi_loan.payments.create!(amount: first_payment,  paid_on: Date.current)
    @vladi_loan.payments.create!(amount: second_payment, paid_on: Date.current)

    assert_equal previous_paid + first_payment + second_payment, @vladi_loan.total_paid
    assert_equal @vladi_loan.total_amount - @vladi_loan.total_paid, @vladi_loan.balance
    assert_not @vladi_loan.paid?
  end

  test "paying the exact remaining balance settles the loan" do
    @vladi_loan.payments.create!(amount: @vladi_loan.balance, paid_on: Date.current)

    assert_equal 0, @vladi_loan.balance
    assert @vladi_loan.paid?
    assert_includes Loan.paid, @vladi_loan
  end

  test "fully paid loan rejects further payments" do
    payment = Payment.new(loan: @ana_paid_loan, amount: 1, paid_on: Date.current)

    assert_not payment.valid?
    assert_includes payment.errors[:amount], "excede el saldo pendiente"
  end

  test "destroying a payment restores the balance" do
    payment = payments(:vladi_partial_one)
    expected_balance = @vladi_loan.balance + payment.amount

    payment.destroy

    assert_equal expected_balance, @vladi_loan.balance
  end
end
