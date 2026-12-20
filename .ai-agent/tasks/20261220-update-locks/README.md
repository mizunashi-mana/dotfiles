# ロックファイルの更新（2026-12-20）

## 目的

`flake.lock` と playwright-cli の更新を取り込む。

## 方針

1. `flake.lock` と `nix/packages/node-pkgs/playwright-cli/package-lock.json` の更新を取り込む
   - playwright-cli: 0.1.26 → 0.1.27（playwright 1.66.0-alpha-2026-12-10 → 1.67.0-alpha-2026-12-17）
2. 前回の方針 5 に従い、hermes-agent の上流 PR [#150967](https://github.com/NousResearch/hermes-agent/pull/150967) の状態を確かめる
   - 2026-12-20 時点で未マージ（OPEN）なので、`nix/packages/default.nix` の回避策は残す

## 完了条件

- [x] `devenv shell lint-all` が通る
- [x] `nishiyamanomacbook-pro` と `nishiyamanomacbook-air` の darwin 設定がビルドできる
- [x] レビューを取り込み CI が通った PR → https://github.com/mizunashi-mana/dotfiles/pull/347

## 作業ログ

- 2026-12-20: 開始。上流 PR #150967 は未マージ。lint-all と Pro・Air のビルドが通ることを確かめた
- 2026-12-20: PR #347 を作成。レビューは Critical 0 / Warning 0 / Info 0。CI（lint・devcontainer の build ×2・CodeQL）が通った
