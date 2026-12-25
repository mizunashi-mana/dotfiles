# Claude Code の既定モデルを Opus 5.6 にする

## 目的

Claude Code の新しいセッションが、既定で Opus 5.6 で始まるようにする。

## 方針

- `nix/programs/claude-code/default.nix` の `settings` に `model = "claude-opus-5-6"` を足す。`~/.claude/settings.json` は Nix store へのシンボリックリンクで、`/model` で選んでも次のセッションに残らないため、Nix 側で指定する。
- エイリアスの `opus` ではなく完全な ID を書く。`opus` は Enterprise プランでは Opus 5.5 になり、ほかのプランでも指すモデルが今後変わりうるため。次の Opus に移るときは、この行を手で更新する。
- `[1m]` は付けない。Opus 5.6 は付けなくても 1M コンテキストで動く。
- モジュールを使う全ホストに効く。`autodev-review-pr` の reviewer の `model: "opus"` は別の指定なので変えない。
- 適用（`darwin-rebuild switch`）はユーザーが行う。

参考: [Model configuration](https://code.claude.com/docs/en/model-config)

## 完了条件

- [x] 全ホストで `programs.claude-code.settings.model` が `claude-opus-5-6` になる（eval で確かめる）
- [x] 両 Mac の darwin 設定がビルドでき、生成された `settings.json` に `model` が入っている
- [x] `claude --model claude-opus-5-6` が応答する
- [x] `devenv shell lint-all` が通る
- [ ] レビューを取り込み CI が通った PR → <URL>

## 作業ログ

- 2026-12-25: 開始
- 2026-12-25: `model` を足した。eval で全 5 ホストの値を、ビルドで両 Mac の `settings.json` の中身を確かめた。`claude --model claude-opus-5-6` の応答と `devenv shell lint-all` も通った
