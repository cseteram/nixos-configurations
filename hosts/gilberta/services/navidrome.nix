{ config, lib, pkgs, ... }:

{
  services.navidrome = {
    enable = true;

    settings = {
      BaseUrl = "https://navidrome.cseteram.dev";
      MusicFolder = "/data/shared/music";

      EnableInsightsCollector = false;
      Agents = "lastfm,listenbrainz";
    };
  };

  services.caddy.virtualHosts."navidrome.cseteram.dev" = {
    extraConfig = ''
      reverse_proxy localhost:4533
    '';
  };
}
