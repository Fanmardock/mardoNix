{
  moduleWithSystem,
  ...
}: {
  # Drift's own flake package already puts mpv and yt-dlp on its PATH,
  # so no additional runtime dependencies are needed here.
  flake.nixosModules.drift = moduleWithSystem ({self', ...}: {
    environment.systemPackages = [
      self'.packages.drift
    ];
  });

  perSystem = {inputs', ...}: {
    packages.drift = inputs'.drift.packages.default;
  };
}
