{ pkgs, ... }:
{
  imports = [
    ../real.nix
    ../hardware/fatty.nix
  ];

  networking.hostName = "fatty";
  networking.hostId = "7c4e91a2";

  specialisation.ollama.configuration = {
    services.ollama.package = pkgs.ollama-rocm;

    services.ollama.host = "0.0.0.0";
    networking.firewall.interfaces."enp14s0".allowedTCPPorts = [ 11434 ];
    systemd.services.ollama = {
      after = [
        "dev-kfd.device"
        "dev-dri-renderD128.device"
      ];

      wants = [
        "dev-kfd.device"
        "dev-dri-renderD128.device"
      ];
    };
  };

  services.ollama = {
    environmentVariables = {
      OLLAMA_KEEP_ALIVE = "-1";
    };
  };

  security.sudo.extraRules = [
    {
      groups = [ "wheel" ];
      commands = [
        {
          command = "${pkgs.zfs}/bin/zfs list";
          options = [ "NOPASSWD" ];
        }
        {
          command = "${pkgs.zfs}/bin/zfs receive";
          options = [ "NOPASSWD" ];
        }
      ];
    }
  ];
}
