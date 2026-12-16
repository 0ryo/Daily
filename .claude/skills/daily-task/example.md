# 課題文の見本（2026-12-12 の設計課題）

管理用の行と「## 1周目のコード」は省いている。課題を作るときは、この見本の並び（タイトル → ブランチ → パートごとの「やること」「条件」「使うトピック」「確かめること」→ 最後のパートの説明問題）に合わせる。条件が5項目以上のパートは、パート1のように「####」の見出しで分ける。課題ページ（`.claude/templates/task-page.html`）は、この形を手がかりにカードを組み立てる。

この見本に書いていないもの（毎日同じルール、答え方、採点のしかた、経緯、タイトルの言い直し）は、課題文に書かない。毎日同じルールは `plan/rules.md` にある。

設計課題でない日は、「### 条件」の代わりに「### 種類 `型名`」の見出しを型ごとに立て、役割の1文、プロパティの表、シグネチャと「目的・引数・戻り値」、「**いつ・どの関数**：何をする」の番号付きリストで書く（SKILL.md の「課題文の書き方」）。

---

# 12/12（土）タブバーで服とコーデを切り替え、コーデを日付の新しい順に出す

- ブランチ：`patim/outfit-model`

## パート1：タブバーとコーデの一覧を作る（3時間）

### やること
画面の一番下にタブバーを置き、「服」のタブで今までの服の一覧を、「コーデ」のタブで新しく作るコーデの一覧を出す。

### 条件
#### タブバー
- 「服」のタブには、今までの服の一覧（`ItemListViewController`）をそのまま使う
- 起動したときは「服」のタブを選んだ状態にする。服の一覧と、そこからの登録・詳細・編集への画面の移り方は今までと同じにする
- 「服」と「コーデ」のタブは、それぞれ上にナビゲーションバーとタイトルを出す

#### コーデの一覧
- 1行に1件のコーデの日付を「2026年12月11日（金）」の形で出す。曜日は、端末の言語が英語でも日本語で出す
- 日付の新しい順に並べる。並べるコードは ViewController に書かず、ViewController 以外の型に置く
- 新しい画面と XIB は、コーデの一覧の1つだけにする

#### コーデのデータ
- コーデの型が持つのは日付だけにする（写真と着た服は持たない）
- 見本のコーデは、2026年12月9日・10日・11日の3件にする。コードには、日付の古い順にも新しい順にもならない順番で書く
- コーデの保存は不要（起動し直すと見本の3件に戻ってよい）

### 使うトピック
- [Date](https://developer.apple.com/documentation/foundation/date)・[Calendar](https://developer.apple.com/documentation/foundation/calendar)・[DateComponents](https://developer.apple.com/documentation/foundation/datecomponents)・[date(from:)](https://developer.apple.com/documentation/foundation/calendar/date(from:))：年・月・日から見本のコーデの日付を作る
- [DateFormatter](https://developer.apple.com/documentation/foundation/dateformatter)・[dateFormat](https://developer.apple.com/documentation/foundation/dateformatter/dateformat)・[locale](https://developer.apple.com/documentation/foundation/dateformatter/locale)：日付を「2026年12月11日（金）」の形の文字列にする
- [sorted(by:)](https://developer.apple.com/documentation/swift/array/sorted(by:))：コーデを日付の新しい順に並べる
- [UITabBarController](https://developer.apple.com/documentation/uikit/uitabbarcontroller)・[viewControllers](https://developer.apple.com/documentation/uikit/uitabbarcontroller/viewcontrollers)：「服」と「コーデ」のタブを並べ、タブごとにナビゲーションを持たせる
- [tabBarItem](https://developer.apple.com/documentation/uikit/uiviewcontroller/tabbaritem)・[init(title:image:tag:)](https://developer.apple.com/documentation/uikit/uitabbaritem/init(title:image:tag:))：タブの名前とアイコンを決める
- [UINavigationController](https://developer.apple.com/documentation/uikit/uinavigationcontroller)・[UITableView](https://developer.apple.com/documentation/uikit/uitableview)：コーデの一覧の上にタイトルを出し、1行に1件のコーデを出す

### 確かめること
- [ ] Xcode で実行する → 画面の下に「服」と「コーデ」のタブが出て、「服」のタブで服の一覧が今までと同じ服で出る
- [ ] 「コーデ」のタブを押す → 「2026年12月11日（金）」「2026年12月10日（木）」「2026年12月9日（水）」の順に3行出る
- [ ] 「服」のタブを押す → どれか1行の服をタップする → 服の詳細が出て、画面の下にタブが出たままになる

## パート2：「＋」でコーデを足す（1時間）

### やること
コーデの一覧に「＋」ボタンを足し、押した日時のコーデを一覧に足す。

### 条件
- 「＋」ボタンは、コーデの一覧の右上に置く
- 足したコーデも、日付の新しい順に並べて出す
- 「服」のタブへ切り替えてから「コーデ」のタブへ戻っても、足したコーデが残っている

### 使うトピック
- [init()](https://developer.apple.com/documentation/foundation/date/init())：「＋」を押した日時の `Date` を作る
- [UIBarButtonItem](https://developer.apple.com/documentation/uikit/uibarbuttonitem)：コーデの一覧の右上にボタンを置く

### 確かめること
- [ ] 「コーデ」のタブを押す → 「＋」を押す → 試した日の日付（12/12 なら「2026年12月12日（土）」）が一番上に出て、4行になる
- [ ] 「服」のタブを押す → 「コーデ」のタブを押す → 試した日の日付が一番上のまま、4行出る

### 説明問題
「＋」でコーデを足したとき、足したコーデが一覧の一番上に出るのはなぜか？

