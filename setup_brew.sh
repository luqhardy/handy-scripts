#!/bin/bash

# 1. Check if Homebrew is installed
if ! command -v brew &> /dev/null; then
    echo "🍺 Homebrew not found. Installing..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    
    # Add Homebrew to PATH for the current session if on Apple Silicon/Linux
    if [ -d "/opt/homebrew/bin" ]; then
        eval "$(/opt/homebrew/bin/brew shellenv)"
    fi
else
    echo "🍺 Homebrew is already installed. Updating..."
    brew update
fi

# 2. Define Lists
FORMULAE=(
    "bat"       # Better cat
    "eza"       # Better ls
    "zoxide"    # Better cd
    "fzf"       # Fuzzy finder
    "tldr"      # Simplified man pages
    "jq"        # JSON processor
    "btop"      # System monitor
    "ffmpeg"    # Media converter
    "ripgrep"   # Fast search (rg)
    "gh"        # GitHub CLI
    "git"       # Latest Git
)

CASKS=(
    "rectangle"             # Window management
    "iterm2"                # Better Terminal
    "font-hack-nerd-font"   # Developer Font with icons
)

# 3. Install Formulae (CLI Tools)
echo "🚀 Installing Formulae..."
for formula in "${FORMULAE[@]}"; do
    if brew list --formula | grep -q "^$formula\$"; then
        echo "✅ $formula is already installed."
    else
        echo "⬇️  Installing $formula..."
        brew install "$formula"
    fi
done

# 4. Install Casks (GUI Apps)
# Check if we are on macOS before installing Casks
if [[ "$OSTYPE" == "darwin"* ]]; then
    echo "🖥️  Installing Casks (macOS Apps)..."
    for cask in "${CASKS[@]}"; do
        if brew list --cask | grep -q "^$cask\$"; then
            echo "✅ $cask is already installed."
        else
            echo "⬇️  Installing $cask..."
            brew install --cask "$cask"
        fi
    done
else
    echo "🐧 Linux detected. Skipping macOS specific Casks."
fi

# 5. Cleanup
echo "🧹 Cleaning up..."
brew cleanup

echo "🎉 Done! Restart your terminal to use the new fonts."
echo "⚠️  NOTE: To activate zoxide and fzf, add the following to your ~/.zshrc or ~/.bashrc:"
echo '   eval "$(zoxide init zsh)"'
echo '   [ -f ~/.fzf.zsh ] && source ~/.fzf.zsh'
