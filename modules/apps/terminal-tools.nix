{ pkgs, lib, ... }:
{
  environment.systemPackages = with pkgs; lib.mkAfter [
    lshw
    evtest
    ncdu
    nvtopPackages.nvidia
    tree
    s-tui
  ];
}
