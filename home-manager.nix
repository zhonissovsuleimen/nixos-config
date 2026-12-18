{ config, inputs, ... }:

{
  imports = [ inputs.pods.homeManagerModules.default ];

  home.stateVersion = config.home.version.release;
  services.pods.enable = true;
}

