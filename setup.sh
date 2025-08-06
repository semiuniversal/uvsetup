#!/bin/bash

set -e

separator() {
    printf -- '------------------------------------------------------------\n'
}

echo "Starting project environment setup..."
separator

# --- Detect Operating System ---
OS_TYPE="$(uname -s)"
case "$OS_TYPE" in
    Linux*)     os="Linux";;
    Darwin*)    os="MacOS";;
    CYGWIN*|MINGW*|MSYS*) os="Windows";;
    *)          os="Unknown";;
esac
echo "Detected Operating System: $os"
separator

# --- Check if 'uv' command is available ---
if ! command -v uv >/dev/null 2>&1; then
    echo "'uv' command not found. Installing 'uv' now..."

    # Use curl or wget to install uv
    if command -v curl >/dev/null 2>&1; then
        bash -c "$(curl -fsSL https://astral.sh/uv/install.sh)" || {
            echo "Error: Failed to install 'uv'. Please install manually: https://astral.sh/uv"
            exit 1
        }
    elif command -v wget >/dev/null 2>&1; then
        bash -c "$(wget -qO- https://astral.sh/uv/install.sh)" || {
            echo "Error: Failed to install 'uv'. Please install manually: https://astral.sh/uv"
            exit 1
        }
    else
        echo "Error: Neither curl nor wget found. Please install 'uv' manually: https://astral.sh/uv"
        exit 1
    fi

    UV_INSTALL_PATH="$HOME/.local/bin"

    if [ -d "$UV_INSTALL_PATH" ] && [[ ":$PATH:" != *":$UV_INSTALL_PATH:"* ]]; then
        export PATH="$UV_INSTALL_PATH:$PATH"
        echo "Temporarily added '$UV_INSTALL_PATH' to PATH for this session."
    fi

    if ! command -v uv >/dev/null 2>&1; then
        echo "'uv' was installed but not found in the current shell."
        echo "Please CLOSE and REOPEN your terminal or run:"
        echo "  export PATH=\"$UV_INSTALL_PATH:\$PATH\""
        echo "Then rerun this script."
        exit 0
    else
        echo "'uv' installed successfully!"
    fi
else
    echo "'uv' command found."
fi

separator

# --- Preemptively remove existing .venv ---
if [ -d ".venv" ]; then
    echo "Existing '.venv' directory found. Removing to start fresh..."
    rm -rf .venv
    echo "Deleted existing '.venv' directory."
else
    echo "No existing '.venv' directory found. Proceeding..."
fi

separator

# --- Create new virtual environment ---
echo "Creating virtual environment '.venv' using 'uv venv'..."
uv venv || {
    echo "Failed to create virtual environment. Please check 'uv' installation."
    exit 1
}
echo "Virtual environment created successfully."

separator

# --- Activate the virtual environment ---
ACTIVATE_SCRIPT=".venv/bin/activate"
if [ ! -f "$ACTIVATE_SCRIPT" ]; then
    echo "Error: Activation script '$ACTIVATE_SCRIPT' not found."
    echo "Make sure the virtual environment was created correctly."
    exit 1
fi
echo "Activating the virtual environment..."
# shellcheck source=/dev/null
source "$ACTIVATE_SCRIPT"
echo "Virtual environment activated."

separator

# --- Verify Python interpreter presence ---
PYTHON_BIN=".venv/bin/python"
if [ ! -x "$PYTHON_BIN" ]; then
    echo "Error: Python interpreter not found at '$PYTHON_BIN'."
    echo "Try deleting '.venv' and rerunning this setup."
    exit 1
else
    echo "Python interpreter found inside the virtual environment."
fi

separator

# --- Install dependencies ---
echo "Installing project dependencies in editable mode using 'uv pip install -e .'..."
uv pip install -e . || {
    echo "Dependency installation failed."
    exit 1
}
echo "Dependencies installed successfully."

separator

# --- Final message ---
echo "Setup complete! 🎉"
echo "You can now use 'python' inside this activated virtual environment to run commands."
echo ""
echo "When opening a new terminal session, remember to activate the virtual environment by running:"
echo "  source .venv/bin/activate"
echo ""
echo "Note: If 'uv' was installed during this run, restart your terminal before rerunning this script."
separator

exit 0
