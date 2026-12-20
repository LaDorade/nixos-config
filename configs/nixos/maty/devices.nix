{ config, pkgs, lib, inputs, mainUser, system, hostName, ... }:
{
  # du bullshit pour que le dongle du clavier soit correctement foncitonnel en sortie de veille

  # Réinitialise le dongle Hator à chaque sortie de veille
  powerManagement.resumeCommands = ''
    sleep 1
    ${pkgs.usbutils}/bin/usbreset 379a:1807 || true
  '';

  # Empêche la mise en veille USB du dongle
  services.udev.extraRules = ''
    ACTION=="add", SUBSYSTEM=="usb", ATTR{idVendor}=="379a", ATTR{idProduct}=="1807", TEST=="power/control", ATTR{power/control}="on"
  '';

  # Optionnel : pour avoir lsusb/usbreset sous la main
  environment.systemPackages = [ pkgs.usbutils ];
}
