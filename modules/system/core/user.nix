{...}: {
  # Define flake part nixosModule "user"
  flake.nixosModules.user = {config, ...}: {
    # Normal nix code
    # Define user called user01
    users.mutableUsers = false;
    users.users.user01 = {
      # Make not root explicitly (prevents permission issues)
      isNormalUser = true;
      # Password hash is provided by sops-nix, not stored in clear text.
      hashedPasswordFile = config.sops.secrets.user01-password-hash.path;
      # Allow use of sudo with password
      extraGroups = [
        "root"
        "wheel"
      ];
    };
  };
}
