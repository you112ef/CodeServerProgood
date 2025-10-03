#!/bin/bash

# Code-Server Pro Setup Script
# This script installs and configures code-server 4.104.2

set -e

echo "🚀 Setting up Code-Server Pro..."

# Create directories
echo "📁 Creating directories..."
mkdir -p ~/.local/lib
mkdir -p ~/.local/bin
mkdir -p ~/.config/code-server
mkdir -p ~/.local/share/code-server/extensions

# Download and install code-server
echo "⬇️  Downloading code-server 4.104.2..."
cd ~/.local/lib
if [ ! -f "code-server-4.104.2-linux-amd64.tar.gz" ]; then
    wget -q https://github.com/coder/code-server/releases/download/v4.104.2/code-server-4.104.2-linux-amd64.tar.gz
fi

# Extract and setup
echo "📦 Extracting code-server..."
mkdir -p code-server-4.104.2
tar -xzf code-server-4.104.2-linux-amd64.tar.gz -C code-server-4.104.2 --strip-components=1

# Create symlink
echo "🔗 Creating symlink..."
ln -sf ~/.local/lib/code-server-4.104.2/bin/code-server ~/.local/bin/code-server

# Create configuration
echo "⚙️  Creating configuration..."
cat > ~/.config/code-server/config.yaml << 'EOF'
bind-addr: 0.0.0.0:5000
auth: password
cert: false
disable-telemetry: true
disable-update-check: true
disable-workspace-trust: true
extensions-dir: /home/ubuntu/.local/share/code-server/extensions
user-data-dir: /home/ubuntu/.local/share/code-server
EOF

# Test installation
echo "🧪 Testing installation..."
export PATH="$HOME/.local/bin:$PATH"
code-server --version

echo "✅ Code-Server Pro setup complete!"
echo ""
echo "To start code-server, run:"
echo "PATH=\"\$HOME/.local/bin:\$PATH\" PASSWORD=\"\$SESSION_SECRET\" code-server --config ~/.config/code-server/config.yaml"
echo ""
echo "Access at: http://localhost:5000"
echo "Password: Use SESSION_SECRET environment variable"