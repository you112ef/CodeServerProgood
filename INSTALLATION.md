# Code-Server Pro Installation Guide

## Quick Setup

Run the automated setup script:

```bash
./setup-code-server.sh
```

## Manual Installation

### 1. Create Required Directories

```bash
mkdir -p ~/.local/lib
mkdir -p ~/.local/bin
mkdir -p ~/.config/code-server
mkdir -p ~/.local/share/code-server/extensions
```

### 2. Download and Install code-server

```bash
cd ~/.local/lib
wget https://github.com/coder/code-server/releases/download/v4.104.2/code-server-4.104.2-linux-amd64.tar.gz
mkdir -p code-server-4.104.2
tar -xzf code-server-4.104.2-linux-amd64.tar.gz -C code-server-4.104.2 --strip-components=1
```

### 3. Create Symlink

```bash
ln -sf ~/.local/lib/code-server-4.104.2/bin/code-server ~/.local/bin/code-server
```

### 4. Create Configuration

Create `~/.config/code-server/config.yaml`:

```yaml
bind-addr: 0.0.0.0:5000
auth: password
cert: false
disable-telemetry: true
disable-update-check: true
disable-workspace-trust: true
extensions-dir: /home/ubuntu/.local/share/code-server/extensions
user-data-dir: /home/ubuntu/.local/share/code-server
```

### 5. Start code-server

```bash
PATH="$HOME/.local/bin:$PATH" PASSWORD="$SESSION_SECRET" code-server --config ~/.config/code-server/config.yaml
```

## Features

- **Full VS Code Experience**: Complete browser-based IDE
- **Terminal Access**: Integrated terminal with shell access
- **Extension Support**: Install extensions from Open VSX Registry
- **File Explorer**: Complete file system operations
- **Git Integration**: Built-in version control
- **Multi-language Support**: Syntax highlighting for all major languages
- **Debugging**: Full debugging support with breakpoints
- **Search**: Advanced search and replace across files
- **Split Editor**: Multiple editor panes
- **Command Palette**: Quick access to all commands

## Configuration

- **Port**: 5000 (bound to 0.0.0.0)
- **Authentication**: Password-based using SESSION_SECRET environment variable
- **Extensions**: Open-VSX Registry (https://open-vsx.org)
- **Telemetry**: Disabled
- **Update Check**: Disabled

## Security

- Authentication uses SESSION_SECRET environment variable
- No sensitive credentials stored in repository
- Config file excludes password (uses environment variable)

## Troubleshooting

### Port Already in Use
If you get "address already in use" error, change the port in config.yaml:
```yaml
bind-addr: 0.0.0.0:5001
```

### Permission Issues
Make sure the script has execute permissions:
```bash
chmod +x setup-code-server.sh
```

### Missing Dependencies
Install required packages:
```bash
sudo apt-get update
sudo apt-get install wget tar
```