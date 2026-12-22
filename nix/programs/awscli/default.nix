{
  packages,
  ...
}:
{
  # nixpkgs の awscli2 は更新が遅れがち (2026-12 時点で 2.36.31、本家は 2.44 系)。
  # override で追従すると、更新のたびに依存 (awscrt など) やテストの調整を
  # 個別に判断する必要が出るため、awscli 本体は Homebrew の formula を使う。
  nixDarwinModules = [
    {
      homebrew.brews = [
        "awscli"
      ];
    }
  ];

  homeManagerImports = [
    {
      home.packages = [
        packages.pkgs.aws-sam-cli
        packages.pkgs.ssm-session-manager-plugin
      ];
    }
  ];
}
