import sys
import os

try:
    import uvicorn
    uv_version = uvicorn.__version__
except ImportError:
    uv_version = "MISSING"

with open("env_output.txt", "w") as f:
    f.write(f"Python Executable: {sys.executable}\n")
    f.write(f"Uvicorn Version: {uv_version}\n")
    f.write(f"CWD: {os.getcwd()}\n")
