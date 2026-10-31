# NixOS-Konfiguration – Überblick

Persönliche NixOS-Flake für mehrere Hosts. Bewertet wird immer der Branch `new`; `main` ist veraltet.

## Hosts

| Flake-Attribut | Hostname | Rolle |
|---|---|---|
| `homePC` | `WillisPC` | Desktop (aktuell nicht im Einsatz, Neuaufbau geplant) |
| `laptopUni` | `laptopUni` | Uni-/Mobilitäts-Laptop |
| `serverHome` | `serverHome` | Heimserver (Nextcloud, Vaultwarden, AdGuard, Minecraft) |

`homePC` und `laptopUni` importieren `common/default.nix`. `serverHome` importiert `common` bewusst **nicht**, weil `common` faktisch ein Desktop-Profil ist. Das führt zu einigen Dopplungen (Locale, Nix-Einstellungen, StateVersion); eine spätere Aufteilung in `common/base` und `common/desktop` ist in `docs/` als mögliche Struktur beschrieben.

## User

- `willi` auf `homePC` und `laptopUni`
- `server` auf `serverHome`

Home-Manager für `willi` wird in `common/default.nix` verdrahtet, für `server` in `hosts/serverHome/serverHome.nix`.

## Wichtige Konventionen

- Systemweite Dinge (Services, Boot, Hardware, Firewall, systemweite CLI) gehören in NixOS-Module.
- GUI-/User-Apps und User-Konfiguration gehören in Home-Manager.
- Host-spezifische Hardware bleibt in `hosts/<host>/hardware-configuration.nix` und wird **nicht** zwischen Hosts kopiert.
- `modules/` enthält derzeit sowohl NixOS- als auch Home-Manager-Module. Beim Einbinden genau prüfen, in welchem Kontext das Modul importiert wird.

## Dokumentation

- [`docs/backups.md`](backups.md) – aktueller Backup-Status und TODO
- [`docs/homepc.md`](homepc.md) – Checkliste für den neuen HomePC
- [`docs/theming.md`](theming.md) – Stylix vs. DMS/matugen (dynamische Farben)
- [`docs/sops-nix.md`](sops-nix.md) – Optionen und Aufwand für Secrets-Management
- [`docs/niri-window-rules.md`](niri-window-rules.md) – Niri-Window-Rules-Referenz

## Aktuelle TODOs

- [ ] Backups aktivieren, sobald ausreichend Festplatten vorhanden sind (`docs/backups.md`).
- [ ] `homePC` nach Hardware-Lieferung neu aufsetzen (`docs/homepc.md`).
- [ ] Prüfen, ob die NixOS-Stylix-Module tatsächlich benötigt werden; die aktive Stylix-Konfiguration ist Home-Manager.
- [ ] Entscheiden, ob DMS/matugen oder Stylix die Farben für GTK/Qt/Terminals/Editoren setzt.
- [ ] Secrets (Passwort-Hashes, Mail-Zugänge, Tokens) später nach `sops-nix` verschieben (`docs/sops-nix.md`).
- [ ] Nextcloud 34 erfolgreich rebuilden/prüfen; danach kann auf Nextcloud 35 aktualisiert werden (nicht überspringen).

## Branch-Hinweis

Der Branch `djj-flake` ist eine separate Konfiguration (Host `AIO`, User `djj`, Hyprland/Waybar). Folgende Dateien werden dort verwendet und sollten bei Aufräumarbeiten im `new`-Branch nicht gelöscht werden:

- `modules/hyprland/hyprland.nix`
- `modules/default.nix`
- `modules/git.nix`
- `common/greetd.nix`
- `home/aliasse.nix`
- `modules/debs/magicq.deb`

Der Branch kann unabhängig vom `new`-Branch weiterentwickelt werden. Änderungen im `new`-Branch wirken sich nicht automatisch auf `djj-flake` aus.
