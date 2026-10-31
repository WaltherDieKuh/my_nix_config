# Theming: Stylix vs. DMS/matugen

## Kurzantwort

**Stylix kann die DMS-Farben nicht live aus dem aktuellen Wallpaper ableiten.** Stylix erzeugt seine Palette zur Nix-Auswertungs-/Build-Zeit aus einem festen `stylix.image` oder einem Base16-Schema. Ändert DMS das Wallpaper zur Laufzeit, merkt Stylix davon nichts.

DMS bringt dafür bereits eine eigene Lösung mit: **matugen**. Die Shell kann ihre Farben aus dem Wallpaper generieren und optional GTK, Qt, Kitty, VSCode, Neovim usw. mitziehen.

## Was DMS kann

In den DMS-Optionen ist `enableDynamicTheming` standardmäßig aktiviert; damit wird `matugen` als Paket mitinstalliert. In der DMS-Oberfläche gibt es unter **Theme & colors** ein dynamisches Theme (`Theme.dynamic`). Die relevanten Einstellungen liegen in `~/.config/dms/settings.json`, u. a.:

- `currentThemeName` (z. B. `dynamic`)
- `matugenScheme`
- `matugenSourceMode`
- `matugenTemplateGtk`, `matugenTemplateQt5ct`, `matugenTemplateKitty`, `matugenTemplateVscode`, `matugenTemplateNeovim`, ...

DMS schreibt diese Datei normalerweise zur Laufzeit. Wenn sie gleichzeitig deklarativ über Home-Manager als Store-Symlink verwaltet wird, können Laufzeitänderungen und Nix-Rebuilds gegeneinander arbeiten. Das ist ein Punkt, den man bewusst entscheiden sollte.

## Drei mögliche Varianten

### A. DMS/matugen für alles (empfohlen für dynamische Farben)

DMS generiert die Palette aus dem Wallpaper und schreibt die App-Themes zur Laufzeit. Stylix wird für die betroffenen Targets deaktiviert, damit sich nicht zwei Systeme um dieselben Dateien streiten. Stylix kann weiterhin für Dinge bleiben, die DMS nicht abdeckt (z. B. Boot/Grub, Cursor, Icons).

Vorteil: echte dynamische Farben ohne Rebuild.
Nachteil: DMS/matugen muss die Ziel-Apps unterstützen; NixOS-/Home-Manager-generierte Dateien dürfen nicht dagegen arbeiten.

### B. Stylix für alles, DMS nur statisch

Stylix bleibt die einzige Farbquelle. DMS bekommt ein festes Theme, das zu Catppuccin Mocha passt. Keine Laufzeit-Anpassung an das Wallpaper.

Vorteil: reproduzierbar, keine Schreibkonflikte.
Nachteil: keine dynamischen Farben.

### C. Stylix aus dem Wallpaper + Rebuild

Man setzt `stylix.image = /pfad/zum/aktuellen/wallpaper` und baut bei jeder Wallpaper-Änderung neu (`home-manager switch` / `nixos-rebuild`). Das ist **nicht live**, sondern ein bewusster Build-Schritt.

Vorteil: eine Farbquelle für alle Stylix-Targets.
Nachteil: jedes Wallpaper-Wechseln kostet einen Rebuild; DMS-Wallpaperwechsel müsste einen Hook bekommen.

## Empfehlung

Wenn du echte dynamische DMS-Farben willst: **Variante A**. DMS/matugen die Shell und die gewünschten Apps themen lassen, Stylix für die restlichen Targets. Dabei pro Target festlegen, wer die Datei besitzt:

- Shell/DMS: DMS
- Kitty: entweder DMS/matugen oder Stylix, nicht beides
- GTK/Qt: entweder DMS/matugen oder Stylix
- VSCode/Neovim: entweder DMS/matugen oder Stylix
- Grub/Plymouth/Cursor/Icons: Stylix bzw. eigene Module

Die aktuelle Konfiguration nutzt Stylix (Catppuccin Mocha) und hat Kitty manuell gefärbt; DMS ist noch nicht auf `dynamic` gestellt. Das ist kein Fehler, aber derzeit gibt es keine dynamische Kopplung.
