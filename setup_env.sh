#!/bin/bash
set -e

# Clone the repository if it doesn't exist
if [ ! -d "VibeVoice" ]; then
    echo "Cloning VibeVoice repository..."
    git clone https://github.com/microsoft/VibeVoice.git
else
    echo "VibeVoice repository already exists."
fi

# Create virtual environment
if [ ! -d "venv" ]; then
    echo "Creating virtual environment..."
    python3 -m venv venv
fi

# Activate virtual environment
source venv/bin/activate

echo "Upgrading pip..."
pip install --upgrade pip

echo "Installing PyTorch for Mac (MPS support)..."
# Install specific version known to work well on Mac or just standard meta package
pip install torch torchvision torchaudio

echo "Installing dependencies..."
# We will install requirements from the repo later, but first specific tools we need
pip install gradio

# Install repo dependencies
echo "Installing VibeVoice package..."
pip install -e VibeVoice/

# Ensure transformers and accelerate are installed (sometimes missing or version conflict)
pip install transformers accelerate

# Install VibeVoice requirements if they exist (though setup.py/pyproject.toml should handle it)
if [ -f "VibeVoice/requirements.txt" ]; then
    echo "Installing VibeVoice requirements..."
    pip install -r VibeVoice/requirements.txt
fi

echo "Setup complete!"
