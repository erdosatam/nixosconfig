{ config, pkgs, lib, ... }:

{
  
  environment.variables = {
    XCURSOR_THEME = "Bibata-Original-Ice";
    XCURSOR_SIZE = "16";
  };


  environment.etc."gtk-3.0/settings.ini".text = ''
    [Settings]
    gtk-cursor-theme-name = Bibata-Original-Ice
    gtk-cursor-theme-size = 16
  '';

  environment.etc."gtk-4.0/settings.ini".text = ''
    [Settings]
    gtk-cursor-theme-name = Bibata-Original-Ice
    gtk-cursor-theme-size = 16
  '';

  fonts.packages = with pkgs; [
    nerd-fonts.fira-code
  ];

  services.dbus = {
    enable = true;
    implementation = "broker";
  };

  services.logind.enable = true;
  security.polkit.enable = true;

services.udev.extraRules = ''
    ACTION=="add", SUBSYSTEM=="backlight", RUN+="${pkgs.coreutils}/bin/chgrp video /sys/class/backlight/%k/brightness", RUN+="${pkgs.coreutils}/bin/chmod g+w /sys/class/backlight/%k/brightness"
  '';

  # wheel csoport jelszó nélkül: reboot/poweroff és flatpak rendszerszintű műveletek
  security.polkit.extraConfig = ''
    polkit.addRule(function(action, subject) {
      if (subject.isInGroup("wheel") && (
        action.id.indexOf("org.freedesktop.login1.") == 0 ||
        action.id.indexOf("org.freedesktop.Flatpak.") == 0
      )) {
        return polkit.Result.YES;
      }
    });
  '';

  programs.xwayland.enable = true;

  programs.niri.enable = true;

  programs.noctalia = {
    enable = true;
    systemd.enable = true;
  };

  services.displayManager.noctalia-greeter = {
    enable = true;
    cursorTheme = {
      package = pkgs.bibata-cursors;
      name = "Bibata-Original-Ice";
    };
  };


  xdg.portal = {
    enable = true;
    extraPortals = [
      pkgs.xdg-desktop-portal-gnome
      pkgs.xdg-desktop-portal-gtk
    ];
    config = {
    niri = {
      default = [ "gnome" "gtk" ];
      "org.freedesktop.impl.portal.FileChooser" = [ "gtk" ];
    };
  };
  };

  services.xserver.xkb = {
    layout = "hu";
    variant = "";
  };

  services.udisks2.enable = true;

  # Opcionális: ha a fájlkezelő (pl. Thunar, Nautilus, PCManFM) GVFS-t használ
  services.gvfs.enable = true;

  # Ha minimalista WM/compositor alatt (pl. Sway, Niri, River, Hyprland) automatikus csatolást szeretnél:
  services.udiskie = {
    enable = true;
    automount = true;
    notify = true;
  };

  programs.fuse.userAllowOther = true;
  services.accounts-daemon.enable = true;
  hardware.bluetooth.enable = true;
  hardware.sane.enable = true;
  services.upower.enable = true;
  services.gnome.gnome-keyring.enable = true;

  environment.systemPackages = with pkgs; [
    fuzzel
    xwayland-satellite
    brightnessctl
    thunar
    thunar-volman
  ];

}
