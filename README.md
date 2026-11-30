# Flamebase Installer

Fast, robust standalone installer for Flamebase Firebase-compatible services on Linux.

## Usage

### Interactive One-Liner
```bash
curl -fsSL https://raw.githubusercontent.com/flamebase-org/installer/main/install.sh | sh
```

### Unattended Binary Installation
```bash
curl -fsSL https://raw.githubusercontent.com/flamebase-org/installer/main/install.sh | sh -s -- \
  --mode binary \
  --services auth,firestore,storage \
  --yes
```

### Pinned Version with Docker
```bash
curl -fsSL https://raw.githubusercontent.com/flamebase-org/installer/main/install.sh | sh -s -- \
  --version v0.1.0 \
  --mode docker \
  --services auth,firestore,storage,functions \
  --yes
```

### Uninstall

Remove binaries and stop/disable systemd services (or Docker containers) while **preserving configuration and data**:

```bash
curl -fsSL https://raw.githubusercontent.com/flamebase-org/installer/main/install.sh | sh -s -- --uninstall
```

Or, if installed in binary mode, run:

```bash
flamebase-uninstall
```

To **completely remove** all config (`/etc/flamebase`), data (`/var/lib/flamebase` or Docker volumes), and the `flamebase` system user:

```bash
curl -fsSL https://raw.githubusercontent.com/flamebase-org/installer/main/install.sh | sh -s -- --uninstall --purge
```
