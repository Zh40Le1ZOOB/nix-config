{ catppuccin }:
final: _: {
  wrappers =
    (final.evalWrappers {
      pkgs = final.extend (
        final: _: {
          catppuccin = catppuccin.packages.${final.stdenv.hostPlatform.system};
        }
      );
      modules = final.lib.filesystem.listFilesRecursive ./modules;
    }).config.build.packages;
}
