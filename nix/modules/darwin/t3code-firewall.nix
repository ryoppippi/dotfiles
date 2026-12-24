{ pkgs, waitForNix, ... }:
let
  t3Port = 3773;

  # Darwin pf matches exact interface names. Tailscale can move between
  # numbered tunnels on reconnect, including after this anchor loads.
  tunnels = builtins.genList (i: "utun${toString i}") 32;
  interfaces = builtins.concatStringsSep ", " tunnels;

  # Network access exposes plain HTTP on every interface. Keep LAN clients
  # out while allowing local clients and the Tailscale HTTPS proxy on lo0.
  rules = pkgs.writeText "t3code.pf" ''
    pass in quick on lo0 proto tcp from any to any port ${toString t3Port}
    pass in quick on { ${interfaces} } inet proto tcp from 100.64.0.0/10 to 100.64.0.0/10 port ${toString t3Port}
    pass in quick on { ${interfaces} } inet6 proto tcp from fd7a:115c:a1e0::/48 to fd7a:115c:a1e0::/48 port ${toString t3Port}
    block return in quick proto tcp from any to any port ${toString t3Port}
  '';
in
{
  # Loaded under the com.apple anchor that the stock /etc/pf.conf already
  # evaluates, so the system ruleset is left untouched. `-E` enables pf with
  # a reference that keeps it on.
  launchd.daemons.t3code-firewall.serviceConfig = {
    ProgramArguments = waitForNix [
      "/sbin/pfctl"
      "-E"
      "-a"
      "com.apple/t3code"
      "-f"
      "${rules}"
    ];
    RunAtLoad = true;
  };
}
