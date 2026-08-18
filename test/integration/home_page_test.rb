require "test_helper"

# The guestbook is the whole product, so the public root is its single page:
# the post-a-message form at the top and the wall of messages below it. This
# test pins the root contract independently of the guestbook flows test.
class HomePageTest < ActionDispatch::IntegrationTest
  test "the root renders the guestbook wall and form" do
    get root_path

    assert_response :success
    assert_select "h1"
    assert_select "form[action=?]", messages_path, count: 1
    assert_select "ol.md-guestbook__wall li.md-guestbook__entry", count: Message.count
    assert_select "a.md-skip-link[href='#main-content']", text: "Skip to main content"
  end
end
