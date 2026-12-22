# aws cli を Homebrew に切り替える

## 目的

Mac の aws cli を 2.42 以上にする。nixpkgs の awscli2 は unstable / master とも 2.36.31 で止まっており（本家は 2.44.7）、flake.lock の更新では上がらない。

## 方針

- `nix/programs/awscli/default.nix` の home-manager `programs.awscli` を外し、`nixDarwinModules` で `homebrew.brews = [ "awscli" ]` にする（mas / ollama と同じ書き方）。
- aws-sam-cli / ssm-session-manager-plugin は Nix のまま。
- Nix のまま override で上げる案（awscli2 2.44.7 + awscrt 0.38.1 + `tests/blackbox` を外す）はビルドできたが、更新のたびに依存やテストの調整を個別に判断する必要があるため採らない。

## 完了条件

- [x] `devenv shell lint-all` が通る
- [x] 両ホスト（nishiyamanomacbook-air / -pro）の darwin 設定がビルドできる
- [x] 両ホストの `homebrew.brews` に awscli が入り、home-manager の profile に Nix 版 `aws` が含まれない（`sam` / `session-manager-plugin` は残る）
- [x] レビューを取り込み CI が通った PR → https://github.com/mizunashi-mana/dotfiles/pull/348

## 作業ログ

- 2026-12-23: 開始。override 案を試してビルドできることを確認した上で、Homebrew 案に決定。
- 2026-12-23: 実装し、両ホストのビルドと brews・profile の中身を確認。`darwin-rebuild switch` の適用はユーザーが行う。
- 2026-12-23: PR #348 を作成。`/autodev-review-pr` の指摘は Critical / Warning / Info とも 0 件で、取り込むものは無し。
