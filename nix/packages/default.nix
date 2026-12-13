{
  inputs,
  system,
  ...
}:
let
  pkgs = import inputs.nixpkgs {
    inherit system;
    config.allowUnfree = true;
  };

  pkgs-stable = import inputs.nixpkgs-stable {
    inherit system;
    config.allowUnfree = true;
  };

  vscode-extensions =
    (import inputs.nixpkgs {
      inherit system;
      config.allowUnfree = true;
      overlays = [ inputs.nix-vscode-extensions.overlays.default ];
    }).nix-vscode-extensions;
in
{
  inherit pkgs pkgs-stable vscode-extensions;

  claude-code = inputs.claude-code.packages.${system}.default;
  codex = inputs.codex.packages.${system}.default;
  # NOTE: darwin では pnpm の clone probe が空の v11/links/ を残してアーカイブに含まれるため、
  # upstream の nix/pnpm-deps-hash (Linux の値) と一致しない。
  # 上流: https://github.com/NousResearch/hermes-agent/issues/150713
  #       https://github.com/NousResearch/hermes-agent/pull/150967 (マージされたらこの上書きを外す)
  # hermes-agent.nix は callPackage を引数で受け取るので、fetchPnpmDeps だけ差し替えた
  # callPackage を渡し、PR と同じく空の v11/links を消してから固定する。
  # これで upstream のハッシュがそのまま使えるので、lock 更新時の手作業は要らない。
  hermes-agent =
    let
      upstream = inputs.hermes-agent.packages.${system}.default;
      # pkgs.extend はパッケージ集合全体を作り直すので、callPackageWith で差し替える。
      hermesCallPackage = pkgs.lib.callPackageWith (
        pkgs
        // {
          fetchPnpmDeps =
            args:
            pkgs.fetchPnpmDeps (
              args
              // pkgs.lib.optionalAttrs ((args.pname or null) == "hermes-agent") {
                # rmdir なので、中身がある場合は消さない。
                preFixup = (args.preFixup or "") + ''
                  rmdir "$storePath/v11/links" 2>/dev/null || true
                '';
              }
            );
        }
      );
    in
    if pkgs.stdenv.hostPlatform.isDarwin then
      upstream.override { callPackage = hermesCallPackage; }
    else
      upstream;

  playwright-cli = pkgs.callPackage ./playwright-cli.nix { };
}
