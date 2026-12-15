{ ... }:
{
  nixpkgs.hostPlatform = "aarch64-darwin";

  systems.darwin.enable = true;
  systems.frontify.enable = true;

  user.name = "alberto.jacome";
}
