#!/bin/bash

echo "🚀 Installing Flashy Conky Widget..."

# 1. Install Dependencies
echo "📦 Checking dependencies..."
if ! command -v jq &> /dev/null; then
    echo "Installing jq (required for weather)..."
    if command -v apt &> /dev/null; then
        sudo apt update && sudo apt install -y jq curl conky-all
    elif command -v pacman &> /dev/null; then
        sudo pacman -S --noconfirm jq curl conky
    else
        echo "⚠️  Please install 'jq', 'curl', and 'conky' manually."
    fi
else
    echo "✅ jq is already installed."
fi

# 2. Install Fonts
echo "🔤 Installing Fonts..."
mkdir -p ~/.local/share/fonts
cp fonts/*.ttf ~/.local/share/fonts/
fc-cache -f

# 3. Install Config
echo "📂 Copying configuration files..."
mkdir -p ~/.config/conky
cp -r config/conky/flashy ~/.config/conky/
cp conkyrc ~/.conkyrc

# 4. Make scripts executable
chmod +x ~/.config/conky/flashy/scripts/*.sh

echo "✅ Installation Complete!"
echo "🎉 Run 'conky' to start the widget!"
