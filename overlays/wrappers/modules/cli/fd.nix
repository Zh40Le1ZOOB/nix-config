{ pkgs, ... }:
{
  wrappers.fd = {
    imports = [ pkgs.wrapWith.modules.default ];
    package = pkgs.fd;
    wrappers.fd.runtimeEnvs.XDG_CONFIG_HOME.value = pkgs.writeTextDir "fd/ignore" ".git/";
  };
}
