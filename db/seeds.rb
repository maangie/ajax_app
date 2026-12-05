# ページの初期データを登録する。
# 同じ名前のページがあれば作らないので、何度実行してもよい。
[ { name: "ページ1", title: "タイトル1" }, { name: "ページ2", title: "タイトル2" } ].each do |attributes|
  Page.find_or_create_by!(name: attributes[:name]) { |page| page.title = attributes[:title] }
end
