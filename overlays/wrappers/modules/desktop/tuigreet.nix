{ config, pkgs, ... }:
{
  wrappers.tuigreet = {
    imports = [ pkgs.wrapWith.modules.default ];
    package = pkgs.tuigreet;
    wrappers.tuigreet = {
      runtimeInputs = [ config.build.packages.niri ];
      prependFlags = [
        "--time"
        "--time-format"
        "%A %F %T"
        "--user-menu"
        "--cmd"
        "niri --session"
      ];
    };
  };
}
