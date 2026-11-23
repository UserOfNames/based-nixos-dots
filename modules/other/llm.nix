{ config, lib, pkgs, ... }:

let
  cfg = config.myModules.other.llm;
in {
  config = lib.mkIf cfg.enable {
    services = {
      ollama = {
        enable = true;
        package = pkgs.ollama-rocm;
      };

      sillytavern = {
        enable = true;

        # Default config path is `${...}/lib/node_modules/sillytavern/config.yaml`, which doesn't exist
        configFile = "${config.services.sillytavern.package}/lib/node_modules/sillytavern/default/config.yaml";
      };
    };
  };
}
