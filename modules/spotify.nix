{
  config,
  pkgs,
  ...
}: {
  # Offizieller Spotify-Client als Audio-Engine.
  #
  # Hintergrund: spotifyd/librespot bekommen fuer dieses Konto keine Audio-Keys
  # mehr (Spotify-seitige Aenderung fuer neuere Konten, librespot Issue #1649).
  # Die Wiedergabe bricht dort mit "error audio key 0 1" ab.
  #
  # Der offizielle Client laeuft als regulaeres Spotify-Connect-Geraet, gibt
  # Audio ueber PipeWire/PulseAudio aus (Standard-Sink, z.B. Bluetooth-Box) und
  # laesst sich weiterhin mit spotify-qt fernsteuern.
  home.packages = with pkgs; [
    spotify
    spotify-qt
  ];
}
