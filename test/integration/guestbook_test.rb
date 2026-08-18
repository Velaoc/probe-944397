require "test_helper"

# The guestbook is the entire product: one public page that lists every
# message newest first and accepts new ones from a small form at the top.
class GuestbookTest < ActionDispatch::IntegrationTest
  test "the wall lists all messages newest first" do
    get root_path

    assert_response :success
    assert_select "h1", text: "Sign the guestbook"
    assert_select "ol.md-guestbook__wall li.md-guestbook__entry", count: Message.count

    wall = css_select("ol.md-guestbook__wall li.md-guestbook__entry").map do |entry|
      entry["data-message-id"].to_i
    end
    expected = Message.order(created_at: :desc, id: :desc).pluck(:id)
    assert_equal expected, wall

    assert_select "ol.md-guestbook__wall li strong", text: "Alan"
    assert_select "ol.md-guestbook__wall li strong", text: "Grace"
    assert_select "ol.md-guestbook__wall li strong", text: "Ada"
  end

  test "posting a message places it at the top of the wall" do
    get root_path
    assert_select "form[action=?]", messages_path, count: 1

    assert_difference("Message.count", 1) do
      post messages_path, params: { message: { name: "Wren", body: "Hello from the build!" } }
    end

    assert_redirected_to root_path
    follow_redirect!

    message = Message.order(created_at: :desc, id: :desc).first
    assert_equal "Wren", message.name
    assert_equal "Hello from the build!", message.body

    first_entry = css_select("ol.md-guestbook__wall li.md-guestbook__entry").first
    assert_equal message.id.to_s, first_entry["data-message-id"]
    assert_select "ol.md-guestbook__wall li strong", text: "Wren"
    assert_select "ol.md-guestbook__wall li p", text: "Hello from the build!"
  end

  test "an invalid message re-renders the wall with errors" do
    assert_no_difference("Message.count") do
      post messages_path, params: { message: { name: "", body: "" } }
    end

    assert_response :unprocessable_entity
    assert_select ".md-field--error", minimum: 1
    assert_select "ol.md-guestbook__wall li.md-guestbook__entry", count: Message.count
  end

  test "the public shell frames the wall" do
    get root_path

    assert_response :success
    assert_select "header.md-top-app-bar"
    assert_select "footer.md-footer"
    assert_select "a.md-skip-link[href='#main-content']", text: "Skip to main content"
    assert_select "link[rel=manifest][href=?]", pwa_manifest_path
  end
end
