# Claude Code の既定モデルを Opus 5.6 にする

## 目的

Claude Code の新しいセッションが、既定で Opus 5.6 で始まるようにする。

## 方針

- `nix/programs/claude-code/default.nix` の `settings` に `model = "claude-opus-5-6"` を足す。`~/.claude/settings.json` は Nix store へのシンボリックリンクで、`/model` で選んでも次のセッションに残らないため、Nix 側で指定する。
- エイリアスの `opus` ではなく完全な ID を書く。`opus` は指すモデルが今後変わりうるうえ、fast mode が有効だと新しいセッションが Opus 5.5 で始まるため。次の Opus に移るときは、この行を手で更新する。
- `[1m]` は付けない。Opus 5.6 は付けなくても 1M コンテキストで動く。
- モジュールを使う全ホストに効く。`autodev-review-pr` の reviewer の `model: "opus"` は別の指定なので変えない。
- Enterprise プランで組織が Opus 5.6 を許可していないときは、完全な ID を書いても許可されたモデルに置き換わる。
- 適用（`darwin-rebuild switch`）はユーザーが行う。

参考: [Model configuration](https://code.claude.com/docs/en/model-config)、[Fast mode](https://code.claude.com/docs/en/fast-mode#opus-5-6-and-fast-mode)

## 完了条件

- [x] 全ホストで `programs.claude-code.settings.model` が `claude-opus-5-6` になる（eval で確かめる）
- [x] 両 Mac の darwin 設定がビルドでき、生成された `settings.json` に `model` が入っている
- [x] `claude --model claude-opus-5-6` が応答する
- [x] `devenv shell lint-all` が通る
- [x] レビューを取り込み CI が通った PR → https://github.com/mizunashi-mana/dotfiles/pull/351

## 作業ログ

- 2026-12-25: 開始
- 2026-12-25: `model` を足した。eval で全 5 ホストの値を、ビルドで両 Mac の `settings.json` の中身を確かめた。`claude --model claude-opus-5-6` の応答と `devenv shell lint-all` も通った
- 2026-12-25: PR #351 を作成。`/autodev-review-pr` の結果は Critical 0 / Warning 0 / Info 1
  - 取り込み: Info「`opus` が Enterprise で Opus 5.5 になる、は完全な ID を選ぶ理由として誤り」→ 公式ドキュメントで確かめ、方針と PR 本文の理由を直した。設定値は変えていない
  - 取り込まなかった指摘: なし
