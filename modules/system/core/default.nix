{
  moduleWithSystem,
  self,
  ...
}: {
  # This module acts as a collection of other modules, for ease
  # of use. Adding another module to this list will import it
  # for all other modules that import this one.

  # Keep in mind that you cannot import this module alongside
  # any of its children. For example, importing this module and
  # the user module in the same block is the same as importing
  # the user module twice, leading to an error due to trying
  # to define the same user twice.

  # Collections should be used for static lists of modules, like
  # those that would make up a basic system, as seen here.

  # Define flake part nixosModule "core"
  flake.nixosModules.core = moduleWithSystem ({pkgs, unfreePkgs, ...}: let
    modules = with self.nixosModules; [
      sops
      user
      bootloader
      imports
    ];
  in {
    imports = modules;

    # Remote access: SSH and serial console for headless/VM use.
    services.openssh = {
      enable = true;
      openFirewall = true;
    };

    boot.kernelParams = ["console=tty0" "console=ttyS0,115200"];
    systemd.services."serial-getty@ttyS0".enable = true;

    # Allow local source builds when a binary cache miss/failure occurs.
    nix.settings.fallback = true;

    # Keep old generations from filling /nix/store.
    nix.gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 7d";
    };

    i18n.defaultLocale = "en_US.UTF-8";
    i18n.supportedLocales = [
      "en_US.UTF-8/UTF-8"
      "it_IT.UTF-8/UTF-8"
      "C.UTF-8/UTF-8"
    ];

    environment.systemPackages = with pkgs; [
      vim
      unzip
      unfreePkgs.p7zip-rar
      usbutils
      lsof
      gvfs
      libnotify
      python315
      curlWithGnuTls
      wget
    ];
  });
}
