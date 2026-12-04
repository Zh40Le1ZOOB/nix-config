{
  config,
  lib,
  pkgs,
  ...
}:
let
  batConfig = pkgs.runCommand "bat-config" { } ''
    mkdir -p $out/themes/
    cp ${pkgs.catppuccin.bat}/Catppuccin\ Mocha.tmTheme $out/themes/
  '';
  batWithThemes = pkgs.wrapWith {
    package = pkgs.bat;
    wrappers.bat.runtimeEnvs.BAT_CONFIG_DIR.value = batConfig;
  };
in
{
  wrappers.bat = {
    imports = [ pkgs.wrapWith.modules.default ];
    package = pkgs.bat;
    wrappers.bat.runtimeEnvs = {
      BAT_CONFIG_DIR.value = batConfig;
      BAT_THEME.value = "Catppuccin Mocha";
      XDG_CACHE_HOME.value = pkgs.runCommand "bat-cache" { } ''
        mkdir -p $out/bat/
        ${lib.getExe batWithThemes} cache -b --target $out/bat/
      '';
    };
  };
}
