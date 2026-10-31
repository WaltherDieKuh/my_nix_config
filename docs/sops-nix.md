# sops-nix – was hängt daran?

## Was es macht

`sops-nix` verschlüsselt Secrets im Repo (z. B. `secrets.yaml`) und entschlüsselt sie beim Aktivieren eines Hosts. NixOS/Home-Manager bekommen die Werte über `sops.secrets.<name>` als Dateien unter `/run/secrets/...`; Dienste können sie über `passwordFile`/`EnvironmentFile` lesen. Die Klartextwerte landen nicht im Nix-Store.

Typische Kandidaten in diesem Repo:

- `users.users.server.hashedPassword` (besser: `hashedPasswordFile`)
- Nextcloud-Adminpasswort (sofern wieder automatisiert)
- Vaultwarden-Admin-Token
- GitHub-Runner-Token
- Rclone-Config/Google-Drive-Zugang
- E-Mail-Passwörter, falls Thunderbird sie deklarativ bekommen soll
- spätere private Schlüssel

## Was du dafür braucht

1. **Verschlüsselungsart**: `age` (einfacher, moderne Keys) oder GPG. Für einen kleinen Host-Verbund ist `age` meist angenehmer.
2. **Empfänger-Keys**: mindestens ein persönlicher Admin-Key und pro Host ein Key. Häufig nimmt man den SSH-Host-Key (`/etc/ssh/ssh_host_ed25519_key`) als age-Identität; dann muss der Host-Key aber stabil und gesichert sein.
3. **Bootstrap**: Der Host muss seinen privaten Key beim Booten lesen können. Bei SSH-Host-Keys ist das unkritisch, solange `/etc/ssh` vorhanden ist. Bei einem separaten age-Key muss er außerhalb des Repos auf dem Host liegen (z. B. `/var/lib/sops-nix/key.txt`) – und dieser Key muss gesichert werden.
4. **`sops`/`age` zum Bearbeiten**: `sops secrets.yaml` lokal; `sops-nix` als Flake-Input und NixOS-/HM-Modul.
5. **Klartext-Historie bereinigen**: Wenn Secrets schon im Git waren, reicht Verschlüsselung für die Zukunft nicht. Die alte Historie enthält sie weiterhin; ggf. History rewrite oder Keys rotieren.

## Aufwand/Risiken

- Zusätzlicher Flake-Input und Modul-Import.
- Key-Management: Wenn der age-Key verloren geht, sind die Secrets nicht mehr entschlüsselbar.
- Host-spezifische Secrets müssen pro Host freigegeben werden (`.sops.yaml` mit `creation_rules`).
- Beim Booten darf die Entschlüsselung nicht an einem nicht gemounteten Medium hängen.
- Bestehende imperative Dateien (z. B. `/var/secrets/nextcloud-admin-pass`, Runner-Token) müssen migriert und danach gelöscht werden.
- Nicht jeder Dienst unterstützt `*File`-Optionen; manchmal braucht es `systemd.services.*.serviceConfig.EnvironmentFile` oder einen kleinen Wrapper.

## Empfohlene Reihenfolge

1. Erst die offensichtlichen Secrets identifizieren und rotieren (Server-Passwort, Tokens).
2. `sops-nix` als Input + Modul hinzufügen.
3. Mit **einem** Secret anfangen (z. B. GitHub-Runner-Token), Restore/Rebuild testen.
4. Dann Passwort-Hashes und Mail-/Rclone-Zugänge migrieren.
5. Zuletzt die alte Klartext-Historie bewerten.

Für den aktuellen Stand: **noch nicht umgesetzt**. Das ist ein eigener, bewusster Schritt – nicht einfach „sops aktivieren“.
