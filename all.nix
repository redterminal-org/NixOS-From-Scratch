{ config, lib, pkgs, ... }:

let
  zfsCompatibleKernelPackages = lib.filterAttrs (
    name: kernelPackages:
    (builtins.match "linux_[0-9]+_[0-9]+" name) != null
    && (builtins.tryEval kernelPackages).success
    && (!kernelPackages.${config.boot.zfs.package.kernelModuleAttribute}.meta.broken)
  ) pkgs.linuxKernel.packages;

  latestKernelPackage = lib.last (
    lib.sort (a: b: lib.versionOlder a.kernel.version b.kernel.version) (
      builtins.attrValues zfsCompatibleKernelPackages
    )
  );
in
{
  imports = [
    ./modules/system
    ./modules/desktop
    ./modules/hardware
    ./modules/development
    ./modules/services
    ./modules/packages
  ];

  programs.zsh.enable = true;
  programs.zsh.enableCompletion = false;
  users.defaultUserShell = pkgs.zsh;
  users.users.root.shell = pkgs.zsh;

  boot.kernelPackages = latestKernelPackage;

  system.stateVersion = "26.05";
}
