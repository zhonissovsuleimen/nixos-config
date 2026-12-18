{ inputs, ... }:

{
  imports = [ inputs.pods.homeManagerModules.default ];

  home.stateVersion = "25.11";
  services.pods.enable = true;
}

