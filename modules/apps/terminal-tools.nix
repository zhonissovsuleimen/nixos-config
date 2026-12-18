{ pkgs, lib, ... }:
{
  environment.systemPackages = with pkgs; lib.mkAfter [
    lshw
    evtest
    ncdu
    nvtop
    tree
    s-tui
  ];
}
