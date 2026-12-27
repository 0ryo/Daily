# 繰り返す書き方

daily-task が、今日の機能で自然に使える書き方を1〜2つ選んで条件に入れる（「最後に使った日」が古いものを優先）。daily-review が、課題の完了時に新しい書き方を足し、繰り返した書き方の日付を更新する。

| 書き方 | 初めて書いた課題 | 最後に使った日 |
|---|---|---|
| `UIBarButtonItem` でナビゲーションバーにボタンを置く | 2026-11-22 | 2026-12-12 |
| `UITextField` と `UITextFieldDelegate`（return キーでキーボードを閉じる） | 2026-11-22 | 2026-11-22 |
| `UIButton` のメニュー（`UIMenu`・`UIAction`）で選ぶ | 2026-11-22 | 2026-11-22 |
| `UISwitch` でオン・オフを受け取る | 2026-11-22 | 2026-11-22 |
| デリゲート（protocol）で別の画面から値を返す | 2026-11-22 | 2026-11-22 |
| `UITableViewDelegate` で行のタップを受け取る | 2026-11-30 | 2026-12-22 |
| `pushViewController` で画面を開き、`init` で値を渡す | 2026-11-30 | 2026-12-12 |
| クロージャで別の画面から値を返し、`[weak self]` を付ける | 2026-12-02 | 2026-12-22 |
| `UITableView` の1行の更新・スワイプで削除 | 2026-12-02 | 2026-12-02 |
| `UITableView` のセクションと `IndexPath` の `section`・`row` | 2026-12-06 | 2026-12-06 |
| `CaseIterable` の `allCases` | 2026-12-06 | 2026-12-06 |
| `class` の Store を複数の画面で共有し、`private(set)` で守る | 2026-12-09 | 2026-12-12 |
| `viewWillAppear(_:)` で戻るたびに表示し直す | 2026-12-09 | 2026-12-12 |
| `Codable` と `JSONEncoder`・`JSONDecoder` | 2026-12-10 | 2026-12-10 |
| `FileManager` と Documents の URL | 2026-12-10 | 2026-12-10 |
| `do`/`catch` と `throws` でエラーを ViewController へ渡す | 2026-12-10 | 2026-12-10 |
| `UIAlertController` を extension で1か所にまとめる | 2026-12-10 | 2026-12-10 |
| `DateComponents` と `Calendar` で `Date` を作る | 2026-12-12 | 2026-12-12 |
| `DateFormatter` の `dateFormat`・`locale` | 2026-12-12 | 2026-12-12 |
| `sorted(by:)` で並べ替えた配列を返すプロパティ | 2026-12-12 | 2026-12-12 |
| `UITabBarController` と `tabBarItem` | 2026-12-12 | 2026-12-12 |
| `firstIndex(where:)` と `id` で、絞り込んだ一覧の行から元の配列の位置を探す | 2026-12-15 | 2026-12-15 |
| 計算プロパティで、表示する配列を絞り込んで返す | 2026-12-15 | 2026-12-15 |
| `sheetPresentationController` の `detents` でハーフモーダルを出す | 2026-12-17 | 2026-12-22 |
| `UIListContentConfiguration` の `secondaryText` で行の2行目を出す | 2026-12-17 | 2026-12-22 |
| オプショナルの配列を `compactMap` で取り出し、`joined(separator:)` でつなぐ | 2026-12-17 | 2026-12-22 |
