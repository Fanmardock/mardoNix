{inputs, ...}: {
  flake.nixosModules.sops = {config, ...}: {
    imports = [inputs.sops-nix.nixosModules.sops];

    sops = {
      age.keyFile = "/etc/sops/age/keys.txt";
      defaultSopsFile = ./secrets.yaml;

      secrets = {
        user01-password-hash = {
          neededForUsers = true;
        };
      };
    };
  };
}
