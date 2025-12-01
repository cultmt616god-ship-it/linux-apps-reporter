# Linux Installed Applications Reporter

A collection of scripts to list and report all installed applications on Ubuntu/Zorin OS systems.

## Features

- Lists APT packages (Debian packages)
- Lists Snap packages
- Lists Flatpak packages
- Lists manually installed programs
- Generates tabular reports
- Outputs reports in Markdown format

## Scripts

### `scripts/list-installed-apps.sh`
Lists all installed applications with detailed information.

### `scripts/list-apps-table.sh`
Generates a tabular report of installed applications.

## Reports

### `reports/installed-apps-report.md`
A comprehensive report of all installed applications in Markdown format.

## Usage

```bash
# Make scripts executable
chmod +x scripts/*.sh

# Run the detailed report
./scripts/list-installed-apps.sh

# Run the tabular report
./scripts/list-apps-table.sh

# Generate Markdown report
./scripts/list-apps-table.sh > reports/installed-apps-report.md
```

## Requirements

- Ubuntu or Zorin OS
- Bash shell
- Standard system utilities (apt, snap, flatpak)

## License

MIT
