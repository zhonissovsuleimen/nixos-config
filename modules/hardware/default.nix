{
  imports = [
    ./gpu.nix
    ./cpu.nix
  ];

  hardware.bluetooth.enable = true;
}
