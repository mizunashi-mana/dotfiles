# ChatGPT デスクトップと Codex をインストール対象から外す

## 目的

ChatGPT のデスクトップアプリ（全 Mac）と Codex CLI（全ホスト）を入れないようにする。

## 方針

- `nix/programs/default-darwin.nix` から `chatgpt`、`nix/programs/default-common.nix` から `codex` の読み込みを消す。
- `nix/programs/chatgpt/` と `nix/programs/codex/` のモジュールは、aquaskk・postman を外したとき（ac1f0b3）と同じく残す。`codex` モジュールが使う flake の入力（`codex-cli-nix`）と `nix/packages/default.nix` の定義も残す。
- Codex は Linux ホスト（desktop-62r22ok / devcontainer）にも入っていたが、ユーザーと相談し、全ホストから外すことにした。
- `~/.codex` の認証情報・履歴・`config.toml` には触らない。
- `homebrew.onActivation.cleanup = "uninstall"` なので、次の `darwin-rebuild switch` で `ChatGPT.app` もアンインストールされる。適用はユーザーが行う。

## 完了条件

- [x] 両 Mac の `homebrew.casks` に `chatgpt` が無い（eval で確かめる）
- [x] 両 Mac と Linux ホストで `programs.codex.enable` が false になる（eval で確かめる）
- [x] 両 Mac の darwin 設定がビルドできる
- [x] `devenv shell lint-all` が通る
- [ ] レビューを取り込み CI が通った PR → <URL>

## 作業ログ

- 2026-12-25: 開始。依頼は ChatGPT デスクトップだけだったが、途中でユーザーの依頼により Codex も対象に加えた
- 2026-12-25: 読み込みを外した。eval で両 Mac の `homebrew.casks` に `chatgpt` が無いこと、全 5 ホストで `programs.codex.enable` が false であることを確かめた。両 Mac のビルドと `devenv shell lint-all` も通った
