# HomePC – Checkliste für den Neuaufbau

Geplante Hardware: **AMD CPU und AMD GPU**, Dual-Boot mit Windows auf **separaten Festplatten**. Monitore bleiben gleich; die genauen Anschlüsse/Modi sind noch nicht bekannt.

## 1. Hardware-Konfiguration neu erzeugen

`hosts/PC/hardware-configuration.nix` ist noch die alte generierte Datei. Sie enthält alte Disk-UUIDs, Swap, `/data` und war für eine NVIDIA-GPU gedacht.

Beim neuen PC:

```bash
sudo nixos-generate-config --root /mnt
```

Danach die neue Datei nach `hosts/PC/hardware-configuration.nix` übernehmen. **Nicht** die alten UUIDs weiterverwenden.

Die NVIDIA-spezifischen Einstellungen wurden bereits aus der Datei entfernt, weil der neue PC eine AMD-GPU bekommt. `hardware.graphics.enable` bleibt für Mesa/AMD relevant.

## 2. Hostname und Flake-Attribut

- Flake-Attribut: `homePC`
- Hostname: `WillisPC`

Der `rebuild`-Alias in `home/aliasse.nix` zeigt standardmäßig auf `laptopUni`. Für den HomePC gibt es deshalb in `hosts/PC/homePC.nix` einen Host-spezifischen Override auf `#homePC`. Wenn du den Hostname lieber auf `homePC` ändern willst, kann der Alias später wieder vereinheitlicht werden.

## 3. Dual-Boot

Beibehalten:

- `boot.loader.grub.useOSProber = true;`
- `time.hardwareClockInLocalTime = true;`

Nur nötig, wenn Windows tatsächlich parallel installiert wird. Bei reinem NixOS-Betrieb können beide Zeilen raus.

## 4. Entfernte HomePC-Dienste

Auf dem HomePC wurden entfernt:

- GNS3
- K3b
- Docker-Daemon und Docker-Gruppe

Falls du eines davon später brauchst, gezielt wieder ergänzen. Auf dem Laptop bleibt GNS3 für die Uni erhalten.

## 5. User/Login

`common/default.nix` setzt für `willi` kein Passwort. Nach der Installation einmalig als root:

```bash
passwd willi
```

Wenn der PC per SSH erreichbar sein soll, den neuen öffentlichen Key in `hosts/serverHome/serverHome.nix` unter `openssh.authorizedKeys.keys` ergänzen. Der alte Key `willi@WillisPC` passt nicht automatisch zu einer Neuinstallation.

## 6. Monitore / Niri

Die alte Hyprland-Konfiguration hatte ein Drei-Monitor-Layout:

```text
DP-2    2560x1440@240
DP-3    1920x1080@100
HDMI-A-1 1920x1080@100
```

Niri hat aktuell keine explizite Output-Konfiguration. Wenn die Monitore am neuen PC wieder so betrieben werden, `output`-Blöcke in der Niri-Konfiguration ergänzen. Am besten host-spezifisch (z. B. ein Home-Manager-Modul nur für `homePC`), damit das Laptop unverändert bleibt. Die genauen Portnamen können sich durch die neue AMD-GPU ändern.

## 7. Netzwerk/VPN

- Netbird ist für die Arbeit gedacht.
- Tailscale ist für private Server-Sachen gedacht.

Beides bleibt bewusst parallel. Der HomePC erbt Netbird über `common/default.nix`; Tailscale ist im Host zusätzlich aktiviert (`services.tailscale.enable = true;`). Damit ist er sowohl im Arbeits- als auch im privaten Server-Netz.

## 8. Prüfen

Nach dem Einsetzen der neuen Hardware-Konfiguration:

```bash
nix eval .#nixosConfigurations.homePC.config.system.build.toplevel.drvPath
nixos-rebuild dry-build --flake .#homePC
```

Erst danach `switch`.
