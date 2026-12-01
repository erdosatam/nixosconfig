{ config, pkgs, ... }:

{
  fonts = {
    fontconfig = {
      enable = true;
    };
  };

  fonts.fontDir.enable = true;
  
  services.teamviewer.enable = true;
  
  environment.systemPackages = with pkgs; [
    lite-xl
    heimdal
    (python3.withPackages (ps: [ ps.i3ipc ps.pip ps.pycairo ]))
    uv
    android-tools
    pmbootstrap
    vim
    libnotify
    wirelesstools
    neovim
    usbutils
    adw-gtk3
    pciutils
    libmtp
    desktop-file-utils
    adwaita-icon-theme
    pop-gtk-theme
    mtp-mount
    qpwgraph
    bibata-cursors
    gamescope
    wofi
    grim
    wl-clipboard
    xwayland-satellite
    upower
    slurp
    ripgrep
    gtk3
    gtk4
    fzf
    lazygit
    mc
    webkitgtk_4_1
    gst_all_1.gst-plugins-base
    gst_all_1.gst-plugins-good
    gst_all_1.gst-plugins-bad
    gst_all_1.gst-plugins-ugly
    gst_all_1.gst-libav
    ffmpeg
    kitty
    wezterm
  ];

  environment.sessionVariables = {
    GST_PLUGIN_SYSTEM_PATH_1_0 = "/run/current-system/sw/lib/gstreamer-1.0";
  };
}
