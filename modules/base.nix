# Base.nix is imported by both desktop/configuration.nix
# or laptop/configuration.nix. It is therefore the place
# for the shared base set of system configurations
{ pkgs, user, ... }:
{
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nixpkgs.config.allowUnfree = true;

  # For programs that require a dynamically linked shared lib. Required because
  # otherwise, those binaries will look at a /lib/ location that contains no such thing
  # because in NixOS they would be in the Nix store. For example: UV, Ruff, Pyrefly..
  programs.nix-ld = {
    enable = true;
  };

  time.timeZone = "Europe/Amsterdam";
  i18n.defaultLocale = "en_US.UTF-8";
  console.keyMap = "us";

  networking.networkmanager.enable = true;

  security.polkit.enable = true;
  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
    config.common.default = [ "hyprland" "gtk" ];
  };

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  services.greetd = {
  enable = true;
  settings.default_session = { command = "${pkgs.tuigreet}/bin/tuigreet --time --cmd start-hyprland";
  user = "greeter";
  };
};

  users.users.${user} = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ];
    shell = pkgs.bashInteractive;
  };

  programs.hyprland = {
  enable = true;
  xwayland.enable = true;
  };



  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "before-home-manager";
    users.${user} = import ../home/fransh.nix;
  };


  # Do not change after the first NixOS installation.
  system.stateVersion = "26.05";
}
