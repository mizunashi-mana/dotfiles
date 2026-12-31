# Claude Code のモデル指定を消し、既定に任せる

## 目的

モデルの固定をやめ、Claude Code の既定のモデル（現在は Opus 5.6）が使われるようにする。

## 方針

- `nix/programs/claude-code/default.nix` の `settings` から `model = "claude-opus-5-6"` を消す。[前のタスク](../20261225-set-claude-default-model/README.md)で足したもの。
- モジュールを使う全ホストに効く。`autodev-review-pr` の reviewer の `model: "opus"` は別の指定なので変えない。
- 適用（`darwin-rebuild switch`）はユーザーが行う。

固定をやめることで変わる点:

- 既定のモデルが更新されると、自動でそれに移る。
- fast mode を有効にすると、新しいセッションは Opus 5.5 で始まる。今の設定に fast mode の指定は無い。
- 公式ドキュメントの要約によると（原文とは未照合）、Enterprise プランの既定は Opus 5.5、`setup-token` だけでログインした環境の既定は Sonnet 5.6。

参考: [Model configuration](https://code.claude.com/docs/en/model-config)、[Fast mode](https://code.claude.com/docs/en/fast-mode)

## 完了条件

- [x] 全ホストの eval で `programs.claude-code.settings.model` が無い
- [x] 両 Mac の darwin 設定がビルドでき、生成された `settings.json` に `model` が無い
- [x] `model` の指定なしで起動して Opus 5.6 が使われる（Team プランの Mac 1 台で確認）
- [x] `devenv shell lint-all` が通る
- [ ] レビューを取り込み CI が通った PR → <URL>

## 作業ログ

- 2027-01-01: 開始。適用中の `settings.json` に `model` が無い Mac（Team プラン、Claude Code 2.1.358）で `claude -p` を実行し、`claude-opus-5-6` が使われることを確かめた
- 2027-01-01: `model` を消した。eval で全 5 ホスト、ビルドで両 Mac の `settings.json` を確かめ、`devenv shell lint-all` も通った
