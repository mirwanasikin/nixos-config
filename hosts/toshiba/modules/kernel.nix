{
  pkgs,
  inputs,
  # config,
  # lib,
  ...
}:

{

  # Kernel Cachy
  nixpkgs.overlays = [
    inputs.nix-cachyos-kernel.overlays.pinned
  ];

  # NOTE: List Kenrel
  #
  boot = {
    # Latest, Zen and RC
    # kernelPackages = pkgs.linuxKernel.packages.linux_testing; # Kernel RC
    # kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-rc;
    # kernelPackages = pkgs.linuxPackages_latest; # Kernel Latest
    # kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-latest;
    # kernelPackages = pkgs.linuxKernel.packages.linux_zen; # Kernel zen
    # kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-bore-x86_64-v2;
    # kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-latest-lto;
    # kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-bore-lto;

    # Kernel LTS
    # kernelPackages = pkgs.linuxPackages; # Kernel LTS
    # kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-lts-lto;
    # kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-lts;
    kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-lts-lto-x86_64-v2;
    # kernelPackages = pkgs.linuxKernel.packages.linux_xanmod; # Kernel xanmod
    # kernelPackages = pkgs.linuxKernel.packages.linux_6_12; # Kernel LTS 6.12
    # kernelPackages = pkgs.linuxKernel.packages.linux_6_6; # Kernel LTS 6.6
    # kernelPackages = pkgs.linuxKernel.packages.linux_6_1; # Kernel LTS 6.1

  };

  # Kernel Compile straight from torvalds
  # boot.kernelPackages = pkgs.linuxPackagesFor (
  #   pkgs.buildLinux {
  #     version = "7.2-rc2";
  #     modDirVersion = "7.2.0-rc2";
  #
  #     src = pkgs.fetchurl {
  #       url = "https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/snapshot/linux-7.2-rc2.tar.gz";
  #       hash = "sha256-HsfZTdYNxjJczbeZfzFz6rSeFNJiokhrmAKKociSbOY=";
  #     };
  #
  #     configfile = config.boot.kernelPackages.kernel.configfile;
  #     allowImportFromDerivation = true;
  #     ignoreConfigErrors = true;
  #     kernelPatches = [ ];
  #   }
  # );

  # Kernel Compile manual
  # boot.kernelPackages = pkgs.linuxPackagesFor (
  #   pkgs.buildLinux {
  #     version = "6.12.103";
  #     modDirVersion = "6.12.103";

  #     src = /home/irwan/linux-stable;
  #     configfile = ./kernel-config/config-6.12;

  #     allowImportFromDerivation = true;
  #     ignoreConfigErrors = false;
  #     kernelPatches = [ ];
  #   }
  # );

  # hardware.deviceTree.enable = false;
  systemd.services.nix-daemon.serviceConfig.TimeoutStartSec = "infinity";
}
