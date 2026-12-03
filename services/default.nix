{ ... }:
{
  imports = [
    ./booru-host.nix
    ./booru.nix
    ./cloudflared_weather.nix
    ./cloudflared_fizjoteraz.nix
    ./docker.nix
    ./gambling-bot.nix
    ./samba.nix
    ./plan-bot.nix
    ./weather.nix
    ./fizjoteraz.nix
  ];

  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = true;
      PermitRootLogin = "no";
    };
  };

  services.tailscale.enable = true;
}
