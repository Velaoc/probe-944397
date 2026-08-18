require "test_helper"

class MessageTest < ActiveSupport::TestCase
  test "a message requires a name and a body" do
    message = Message.new
    assert_not message.valid?
    assert_includes message.errors[:name], "can't be blank"
    assert_includes message.errors[:body], "can't be blank"
  end

  test "a message caps name and body length" do
    message = Message.new(name: "x" * 61, body: "y" * 501)
    assert_not message.valid?
    assert_includes message.errors[:name], "is too long (maximum is 60 characters)"
    assert_includes message.errors[:body], "is too long (maximum is 500 characters)"
  end

  test "newest_first orders by posted-at descending" do
    first = messages(:ada)
    last = messages(:alan)

    assert_equal [ last.id, messages(:grace).id, first.id ], Message.newest_first.pluck(:id)
  end
end
