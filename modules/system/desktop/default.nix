{
  moduleWithSystem,
  self,
  ...
}: {
  # Desktop Attribute, brings together all things you would need for a desktop

  # Segmenting like this makes it easier to have different types of machines
  # Using the same config, like having a "laptop" attribute if you need different
  # packages there, etc.
  flake.nixosModules.desktop = moduleWithSystem ({pkgs, unfreePkgs, ...}: let
    modules = with self.nixosModules; [
      core
      networking
      windows-manager
      flatpak
    ];
  in {
    imports = modules;

    virtualisation.vmVariant = {
      virtualisation = {
        graphics = true;
        qemu.options = [
          "-vga none"
          "-device virtio-vga-gl"
          "-display gtk,gl=on"
        ];
        # Mount host age key into VM for sops-nix bootstrapping.
        # Create this file on the host before running build-vm:
        #   mkdir -p /tmp/sops-age && cp /path/to/keys.txt /tmp/sops-age/keys.txt
        sharedDirectories.sops-age-keys = {
          source = "/tmp/sops-age";
          target = "/mnt/sops-age-keys";
        };
      };

      # Use the host-mounted key in VM builds.
      sops.age.keyFile = pkgs.lib.mkForce "/mnt/sops-age-keys/keys.txt";
    };

    # Add those packages to every desktop
    environment.systemPackages =
      (with pkgs; [
        lazygit
        mpv
        blueman
        bluez
        bluez-tools
        quickshell
        unfreePkgs.google-chrome
      ]);
  });
}
