require "test_helper"

# Page と、その初期データを登録する seeds のテスト。
class PageTest < ActiveSupport::TestCase
  # seeds で 2 ページ登録され、もう一度実行しても増えないことを確かめる。
  #
  # 戻り値:: なし
  test "seeds で初期データを登録し、二度実行しても重複しない" do
    Page.delete_all

    2.times { load Rails.root.join("db/seeds.rb") }

    assert_equal [ [ "ページ1", "タイトル1" ], [ "ページ2", "タイトル2" ] ],
                 Page.order(:name).pluck(:name, :title)
  end
end
