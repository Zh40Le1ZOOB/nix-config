{ pkgs, ... }:
{
  wrappers.eza = {
    imports = [ pkgs.wrapWith.modules.default ];
    package = pkgs.eza;
    wrappers.eza.prependFlags = [
      "--icons"
      "auto"
    ];
  };
}
