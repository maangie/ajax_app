require "test_helper"

# PagesController のテスト。
class PagesControllerTest < ActionDispatch::IntegrationTest
  # ページの一覧が表示されることを確かめる。
  #
  # 戻り値:: なし
  test "ページの一覧を表示する" do
    get pages_url

    assert_response :success
    assert_select "h1", "Pages#index"
  end
end
