#default imports
{
  imports = [
    ./kitty.nix
    # niri is a per-user (home-manager) module; include from the user's config instead
    ./email.nix
    ./git.nix
    ./spotifyd.nix
  ];
}
