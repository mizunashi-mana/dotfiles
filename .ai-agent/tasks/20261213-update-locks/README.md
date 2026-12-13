# ロックファイルの更新（2026-12-13）

## 目的

`flake.lock` と playwright-cli の更新を取り込み、`setup.sh` が失敗する状態を直す。据え置いていた hermes-agent も最新に上げる。

## 方針

1. `flake.lock`（hermes-agent を含む）と `nix/packages/node-pkgs/playwright-cli/package-lock.json` の更新を取り込む
2. unstable の gnuplot 6.0.6 は darwin で `info` 出力を作れずビルドが落ちるので、`pkgs-stable` から入れる
3. hermes-agent の pnpm-deps は darwin でハッシュが一致しない（上流 [#150713](https://github.com/NousResearch/hermes-agent/issues/150713)）。上流の修正 PR [#150967](https://github.com/NousResearch/hermes-agent/pull/150967) と同じく、`fetchPnpmDeps` に `preFixup` で空の `v11/links` を `rmdir` する処理を足して回避する。`hermes-agent.nix` が引数で受け取る `callPackage` を `.override` で差し替えて注入する
4. hermes-agent の据え置きをやめたので、`flake.nix` のコメントを直す
5. 次に lock を更新するときは、上流 PR #150967 がマージされたかを確かめ、マージされていれば `nix/packages/default.nix` の回避策を外す

## 完了条件

- [x] `devenv shell lint-all` が通る
- [x] `nishiyamanomacbook-pro` と `nishiyamanomacbook-air` の darwin 設定がビルドできる
- [x] hermes-agent の pnpm-deps を手元でビルドし直して、上流のハッシュと一致する
- [x] レビューを取り込み CI が通った PR → https://github.com/mizunashi-mana/dotfiles/pull/346

## 作業ログ

- 2026-12-13: 開始
- 2026-12-13: lint-all と Pro・Air のビルドが通ることを確かめた。hermes-agent の pnpm-deps は `--rebuild` で手元でビルドし直し、上流のハッシュ（`sha256-H26S3Sad…`）と一致した。darwin 用のハッシュを別に持つ案も試したが、lock 更新のたびに書き換えが要るので rmdir 方式にした
- 2026-12-13: PR #346 を作成。レビューは Critical 0 / Warning 0 / Info 2。どちらも取り込んだ
  - Info 1（`pkgs.extend` はパッケージ集合全体を作り直す）: `pkgs.lib.callPackageWith` で `fetchPnpmDeps` だけ差し替える形にした。pnpm-deps の derivation が変わらないこと、Pro・Air のビルドと lint-all が通ることを確かめ直した
  - Info 2（上流の修正がマージされたことに気づく手段がコメントだけ）: 方針 5 に、次の lock 更新時に上流 PR #150967 の状態を確かめることを書いた
