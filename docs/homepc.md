# HomePC – Checkliste für den Neuaufbau

Geplante Hardware: **AMD CPU und AMD GPU**, Dual-Boot mit Windows auf **separaten Festplatten**. Monitore bleiben gleich; die genauen Anschlüsse/Modi sind noch nicht bekannt.

## 1. Hardware-Konfiguration neu erzeugen

`hosts/PC/hardware-configuration.nix` ist noch die alte generierte Datei. Sie enthält alte Disk-UUIDs, Swap, `/data` und war für eine NVIDIA-GPU gedacht.

Beim neuen PC:

```bash
sudo nixos-generate-config --root /mnt
```

Danach die neue Datei nach `hosts/PC/hardware-configuration.nix` übernehmen. **Nicht** die alten UUIDs weiterverwenden.

Die NVIDIA-spezifischen Einstellungen wurden bereits aus der Datei entfernt, weil der neue PC eine AMD-GPU bekommt. `hardware.graphics` (inkl. `enable32Bit` für Steam/Proton) und `hardware.amdgpu.initrd.enable` stehen in `hosts/PC/homePC.nix`, damit sie beim Überschreiben der Hardware-Datei erhalten bleiben.

Swap: Es wird **keine** Swap-Partition angelegt; `homePC.nix` aktiviert `zramSwap`. Falls `nixos-generate-config` trotzdem `swapDevices` erzeugt, entfernen.

CachyOS-Kernel: Kommt über `common/default.nix` (`linuxPackages_cachyos` aus chaotic-nyx). Das Live-System kennt den Chaotic-Cache noch nicht, deshalb bei `nixos-install` den Cache mitgeben – sonst wird der Kernel lokal kompiliert:

```bash
sudo nixos-install --flake .#homePC \
  --option extra-substituters https://nyx-cache.chaotic.cx/ \
  --option extra-trusted-public-keys "nyx-cache.chaotic.cx:dJxTrgMC3V3cFfyIiBQDQorG6k1LsqurH/srpMSq7qk="
```

Installation aus dem Live-System (nach dem Partitionieren/Mounten unter `/mnt`):

```bash
nix-shell -p git
git clone <repo> /mnt/home/willi/my_nix_config   # Branch `new`
cd /mnt/home/willi/my_nix_config && git checkout new
sudo nixos-generate-config --root /mnt --show-hardware-config > hosts/PC/hardware-configuration.nix
git add hosts/PC/hardware-configuration.nix        # Flakes sehen nur getrackte Dateien
sudo nixos-install --flake .#homePC   # mit Cache-Optionen, siehe unten
```

Danach Besitzer des Repos korrigieren (`chown -R willi:users ~/my_nix_config`), sobald der User existiert.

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

### Keys und Logins (nicht deklarativ)

- **SSH-Key zuerst erzeugen** (`ssh-keygen -t ed25519`): `modules/git.nix` signiert jeden Commit mit `~/.ssh/id_ed25519.pub` – ohne Key schlägt jeder Commit fehl. Den Public Key auf GitHub als *Authentication* **und** *Signing* Key eintragen und den alten `willi@WillisPC`-Eintrag in `serverHome.nix` ersetzen.
- **GPG-Key** vom Laptop importieren (`gpg --export-secret-keys` → `gpg --import`), sonst sind `pass`/Browserpass nicht entschlüsselbar. Password-Store-Repo nach `~/.password-store` klonen.
- `rclone config` für das Remote `gdrive` – bis dahin startet `rclone-gdrive` alle 10 s neu.
- Nextcloud-Client anmelden, Thunderbird-Passwörter eingeben.
- `netbird up` (Arbeit) und `sudo tailscale up` (privat).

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
