# ロックファイルの更新（2026-12-25）

## 目的

`flake.lock` の更新を取り込む。

## 方針

1. `flake.lock` の更新を取り込む
   - nixpkgs (unstable) は差分なし
   - playwright-cli は 0.1.27 が最新なので変更なし
2. hermes-agent の上流 PR [#150967](https://github.com/NousResearch/hermes-agent/pull/150967) の状態を確かめる
   - 2026-12-25 時点で未マージ（OPEN）なので、`nix/packages/default.nix` の回避策は残す

## 完了条件

- [x] `devenv shell lint-all` が通る
- [x] `nishiyamanomacbook-pro` と `nishiyamanomacbook-air` の darwin 設定がビルドできる
- [x] レビューを取り込み CI が通った PR → https://github.com/mizunashi-mana/dotfiles/pull/349

## 作業ログ

- 2026-12-25: 開始。上流 PR #150967 は未マージ。lint-all と Pro・Air のビルドが通ることを確かめた
- 2026-12-25: PR #349 を作成。レビューは Critical 0 / Warning 0 / Info 0
