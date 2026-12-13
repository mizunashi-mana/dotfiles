{
  packages,
  ...
}:
{
  homeManagerImports = [
    {
      home.packages = [
        # NOTE: unstable の gnuplot 6.0.6 は darwin で info 出力が生成されずビルドが失敗するため、
        # stable を使っている。unstable で直ったら戻す。
        packages.pkgs-stable.gnuplot
      ];
    }
  ];
}
