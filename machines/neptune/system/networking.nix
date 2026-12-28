{
  systemd.network.networks = {
    "internal".address = [ "10.1.0.8/16" ];

    "upc_intranet" = {
      name = "ens19";
      address = [ "10.5.157.24/28" ];
      gateway = [ "10.5.157.30" ];
      dns = [ "9.9.9.9" ];
    };
  };
  #used with podman
  #boot.kernel.sysctl."net.ipv4.ip_unprivileged_port_start" = 80;
  services.dnsmasq = {
    enable = true;
    resolveLocalQueries = true;
    settings = {
      listen-address = [ "127.0.0.1" "10.1.0.8" "10.5.157.24" ];
      bind-interfaces = true;
      localise-queries = true;
      server = [ "9.9.9.9" ];
      address = [
        "/challenges.vilahack.com/127.0.0.1"
        "/challenges.vilahack.com/10.1.0.8"
        "/challenges.vilahack.com/10.5.157.24"
      ];
    };
  };
  networking = {
    hostName = "neptune";
    firewall = {
      allowedTCPPorts = [ 80 53 ];
      allowedUDPPorts = [ 53 ];
      interfaces."ens18".allowedTCPPorts = [ 8080 ];
    };
  };
}
