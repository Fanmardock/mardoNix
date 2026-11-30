{lib, ...}: {
  # Define flake part nixosModule "bootloader" and pass in pkgs
  flake.nixosModules.bootloader = {pkgs, ...}: {
    # Normal nix code
    boot = {
      loader = {
        # Set bootloader timeout
        timeout = 2;
        grub = {
          enable = true;
          # BIOS/legacy boot (e.g. simple VM with a single disk).
          # For UEFI systems, override with:
          #   boot.loader.grub.device = "nodev";
          #   boot.loader.grub.efiSupport = true;
          #   boot.loader.efi.canTouchEfiVariables = true;
          device = lib.mkDefault "/dev/vda";
          efiSupport = lib.mkDefault false;
          configurationLimit = 10;
        };
      };

      # Set kernel to latest available version
      kernelPackages = pkgs.linuxPackages_latest;
    };
  };
}
