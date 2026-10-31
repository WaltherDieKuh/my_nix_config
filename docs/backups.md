# Backups – aktueller Stand und TODO

## Status

**Es gibt derzeit kein vollständiges Backup.**

- `modules/backup.nix` ist vorhanden, wird aber von `hosts/serverHome/serverHome.nix` **nicht importiert** (Zeile ist auskommentiert).
- Dadurch laufen weder `services.postgresqlBackup` noch die Borg-Jobs.
- Vaultwarden hat nur sein lokales `backupDir` unter `/var/backup/vaultwarden`.
- In `hosts/serverHome/hardware-configuration.nix` gibt es kein `/mnt/backup`-Dateisystem.
- `modules/backup.nix` würde ohne externes Medium nach `/mnt/backup/borg` schreiben. Ohne Mount landet das auf der Root-Platte oder schlägt fehl.
- Es gibt noch keine externe Backup-Platte.

## Was gesichert werden muss

| Pfad | Inhalt |
|---|---|
| `/var/lib/nextcloud` | Nextcloud-Daten |
| `/var/backup/postgresql` | PostgreSQL-Dump der Nextcloud-DB |
| `/var/lib/vaultwarden` | Vaultwarden-Daten/Anhänge |
| `/var/backup/vaultwarden` | automatische Vaultwarden-SQLite-Backups |
| `/var/lib/AdGuardHome` | AdGuard-Konfiguration und Statistik |
| ggf. `/var/www/portfolio` | statische Portfolio-Dateien (aus Nextcloud generiert) |

## TODO, sobald Festplatten vorhanden sind

1. Externe Platte dauerhaft mounten, z. B. über `fileSystems."/mnt/backup"` in der Server-Hardware-Konfiguration.
2. Sicherstellen, dass der Backup-Job erst nach dem Mount startet:
   - `systemd.services."borgbackup-job-localBackup".unitConfig.RequiresMountsFor = [ "/mnt/backup" ];`
   - oder ein eigener Mount-Service mit `After=`/`Requires=`.
3. `hosts/serverHome/serverHome.nix` importiert `../../modules/backup.nix` erst dann wieder aktivieren, wenn der Mount existiert.
4. Prüfen, ob `encryption.mode = "none"` für eine portable Platte ausreicht. Für eine Platte, die das Haus verlässt, besser `repokey`/`keyfile` mit Passphrase verwenden.
5. Restore einmal testen, nicht nur das Backup.
6. Optional: zusätzliche Offsite-Kopie (z. B. restic zu einem entfernten Ziel), damit ein Brand/Diebstahl nicht alle Backups vernichtet.

## Wichtige Regel

Nicht einfach `modules/backup.nix` einkommentieren, solange `/mnt/backup` nicht zuverlässig gemountet ist. Sonst entsteht ein Backup, das auf der falschen Platte liegt oder regelmäßig fehlschlägt.
