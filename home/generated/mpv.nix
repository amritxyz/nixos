# generated from the Arch dotfiles; edit this file, then rebuild
{ pkgs, ... }:
{
  xdg.configFile."mpv/mpv.conf".text = ''
    geometry=70%x70%
    ytdl-format=bestvideo[height<=720]+bestaudio/best
    hwdec=vaapi
  '';
  xdg.configFile."mpv/input.conf".text = ''
    l seek 5
    h seek -5
    j seek -60
    k seek 60
    S cycle sub
  '';
}
