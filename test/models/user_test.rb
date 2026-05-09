# test/models/user_test.rb
require "test_helper"

class UserTest < ActiveSupport::TestCase
  setup do
    @vladi = users(:vladi)
    @ana = users(:ana)
  end

  test "outstanding_balance sums balances across simultaneous loans" do
    assert_equal 7300.00, @vladi.outstanding_balance
    assert_equal 0,       @ana.outstanding_balance
  end
end
