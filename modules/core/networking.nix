{
  networking.networkmanager.enable = true;
  networking.hostName = "notebook";
  networking.enableIPv6 = false;
  boot.kernel.sysctl."net.ipv4.ip_forward" = 1;
  networking.nameservers = ["8.8.8.8" "9.9.9.9"];
  networking.firewall = {
    enable = true;
    trustedInterfaces = [ "enp1s0" ];
    allowedUDPPorts = [ 67 68 ];
  };
}
