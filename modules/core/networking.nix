{
  networking.networkmanager.enable = true;
  networking.hostName = "notebook";
  networking.enableIPv6 = false;
  boot.kernel.sysctl."net.ipv4.ip_forward" = 1;
  networking.wireless.enable = false;
  networking.nameservers = [ "1.1.1.1" "8.8.8.8" ];
  networking.firewall = {
    enable = true;
    trustedInterfaces = [ "enp1s0" ];
    allowedUDPPorts = [ 67 68 ];
  };
}
