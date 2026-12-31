# ロックファイルの更新（2027-01-01）

## 目的

`flake.lock` の更新を取り込む。`update-pkgs` の後に `setup.sh` が失敗するのを直す。

## 原因

更新後の nixpkgs (unstable, `c844c734`) では `microsoft-gsl` 4.2.2 が darwin でビルドできない。新しい clang の `-Wlifetime-safety-*` の警告が、テストの `-Werror` でエラーになる。`microsoft-gsl` → `onnxruntime` → `hermes-agent` と依存しているため、システム全体のビルドが落ちる。

## 方針

1. nixpkgs は前のリビジョン（`1e69be93`）に据え置き、ほかの input の更新を取り込む
   - `microsoft-gsl` に `-Wno-error` を付ける overlay でも直ることは確かめたが、onnxruntime を手元でビルドすることになるため採らなかった
2. nixpkgs の上流 PR [#607742](https://github.com/NixOS/nixpkgs/pull/607742) が nixpkgs-unstable に届いたら据え置きをやめる
   - 2027-01-01 時点で未マージ（OPEN）。それまでは `update-pkgs` を走らせると nixpkgs も上がるので、同じ失敗が起きる
3. playwright-cli は 0.1.27 が最新なので変更なし
4. hermes-agent の上流 PR [#150967](https://github.com/NousResearch/hermes-agent/pull/150967) は 2027-01-01 時点で未マージ（OPEN）なので、`nix/packages/default.nix` の回避策は残す

## 完了条件

- [x] `devenv shell lint-all` が通る
- [x] `nishiyamanomacbook-pro` と `nishiyamanomacbook-air` の darwin 設定がビルドできる
- [x] レビューを取り込み CI が通った PR → https://github.com/mizunashi-mana/dotfiles/pull/352

## 作業ログ

- 2027-01-01: 開始。失敗を再現し、原因を特定した。ユーザーと相談し、nixpkgs を据え置く方針にした
- 2027-01-01: nixpkgs を据え置いた `flake.lock` で、lint-all と Pro・Air のビルドが通ることを確かめた
- 2027-01-01: PR #352 を作成。レビューは Critical 0 / Warning 0 / Info 1。Info（据え置きの理由と解除条件を `flake.nix` にコメントで残す）を取り込んだ
