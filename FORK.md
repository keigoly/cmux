# About this fork

This repository ([keigoly/cmux](https://github.com/keigoly/cmux)) is an unofficial fork of [cmux](https://github.com/manaflow-ai/cmux), a macOS terminal app, and is not affiliated with Manaflow, the maker of cmux.

- Base version: `v0.65.2.2` (commit `12023d89feb5425c766ba05e8d8e4cfc176e3991`). Changes started on 2026-12-24.
- Branches: Changes are on `custom-tab`. `main` is an unmodified copy of upstream.

## Changes from upstream

1. Added a custom sidebar button to the button row at the top of the right sidebar (Files, Find, Vault, etc.). In upstream `v0.65.2.2`, a custom sidebar can be opened with `cmux right-sidebar set custom <name>`, but because there is no button in that row, switching to another view leaves no button to return to it. This incorporates 4 commits from unmerged upstream pull request [#20845](https://github.com/manaflow-ai/cmux/pull/20845) by Austin Wang (@austinywang), preserving authorship.
2. The button displays the selected sidebar's name instead of "Custom", with the `list.bullet.rectangle` icon instead of a magic wand. Long names are shortened.
3. Clicking the button keeps text input focus in the terminal.
4. Added `.github/workflows/fork-build.yml` to build this app on a GitHub-hosted Mac.

## Building

Fork this repository to your own account, set `custom-tab` as the default branch, and manually run "Fork build" in the Actions tab. The built app can be downloaded from Artifacts on that run's page. GitHub cancels a run that gets no free Mac within 15 minutes; if that happens, run it again.

## Notes

- The built app is named `cmux DEV custom-tab`. It uses a separate name, settings, and socket from an installed cmux, so it can run side by side. However, both read configuration files in `~/.config/cmux/` and `~/.cmuxterm/`.
- The built app runs only on Macs with Apple silicon. It is ad hoc signed and is not notarized by Apple. It does not update automatically.
- Like the official app, the built app sends anonymous usage data and crash reports to upstream by default. This can be turned off in settings ("Send anonymous telemetry").
- Please do not report issues that occur in this fork to upstream.

## License

Same as upstream. The app and CLI are licensed under GPL-3.0-or-later ([LICENSE](LICENSE)), and the server component is under Business Source License 1.1 ([web/LICENSE](web/LICENSE)).

---

## 日本語

このリポジトリ ([keigoly/cmux](https://github.com/keigoly/cmux)) は、macOS 用のターミナルアプリ [cmux](https://github.com/manaflow-ai/cmux) の非公式フォークであり、cmux を作っている Manaflow とは関係ありません。

- 元にした版は `v0.65.2.2` (コミット `12023d89feb5425c766ba05e8d8e4cfc176e3991`) で、変更を始めた日は 2026-12-24 です。
- 変更は `custom-tab` ブランチにあります。`main` ブランチは本家の写しで、変更していません。

### 本家との違い

1. 右サイドバーの上に並ぶボタン (Files、Find、Vault など) に、自作のサイドバー (custom sidebar) のボタンを追加しました。本家の `v0.65.2.2` でも `cmux right-sidebar set custom <name>` で自作のサイドバーを表示できますが、並びにボタンがないため、別の表示に切り替えるとボタンでは戻れません。この修正は、本家でまだ採用されていないプルリクエスト [#20845](https://github.com/manaflow-ai/cmux/pull/20845) の 4 つのコミットを、作者名を残したまま取り込んだものです (作者: Austin Wang さん / @austinywang)。
2. そのボタンには「Custom」ではなく選択しているサイドバーの名前を表示します。長い名前は短く縮めます。絵は魔法の杖ではなく、箇条書きのある四角 (`list.bullet.rectangle`) です。
3. そのボタンを押しても、文字の入力先はターミナルのまま変わりません。
4. GitHub が用意している Mac でこのアプリをビルドする手順として、`.github/workflows/fork-build.yml` を追加しました。

### ビルド方法

このリポジトリを自分のアカウントへフォークし、`custom-tab` ブランチを既定のブランチにしたうえで、Actions の画面から「Fork build」を手動で開始してください。出来上がったアプリは、その実行画面の Artifacts から取得できます。空いている Mac がないと、GitHub は 15 分で実行を取り消します。その場合は、もう一度実行してください。

### 注意点

- 出来上がるアプリの名前は「cmux DEV custom-tab」です。インストール済みの cmux とは別の名前・設定・ソケットを使うため、並べて動かせます。ただし、`~/.config/cmux/` と `~/.cmuxterm/` にある設定ファイルは両方が読み込みます。
- 出来上がるアプリは、Apple シリコンの Mac でだけ動きます。署名は ad hoc であり、Apple の公証 (notarization) は受けていません。また、自動では更新されません。
- 公式のアプリと同じく、初期設定では匿名の利用状況とクラッシュの記録を本家へ送信します。設定の「Send anonymous telemetry」(日本語の画面では「匿名のテレメトリを送信」) でオフにできます。
- このフォークで起きた問題は、本家へ報告しないでください。

### ライセンス

本家と同じです。アプリと CLI は GPL-3.0-or-later ([LICENSE](LICENSE))、サーバー部分は Business Source License 1.1 ([web/LICENSE](web/LICENSE)) です。
