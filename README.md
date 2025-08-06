# Python Environment Setup Scripts for use with UV

This repository contains reusable cross-platform scripts to **automatically set up a Python virtual environment and dependencies** using the `uv` Python environment manager. This specifically requires **modern Python packaging with pyproject.toml**. 

- Works on **Linux/macOS** (`setup.sh` script)
- Works on **Windows PowerShell** (`windows_setup.ps1` script)
- Designed to be reusable and **project-agnostic** — simply place these scripts in any Python project root and run to get your development environment ready.
- Designed to **be user-friendly for non-technical audiences** with extensive feedback and instructions.

## Features

- Detects and installs `uv` if missing
- Preemptively deletes existing `.venv` to ensure clean environments
- Creates a Python virtual environment using `uv`
- Activates the virtual environment
- Installs project dependencies in editable mode (`uv pip install -e .`)
- Provides clear, user-friendly messaging and error handling
- Cross-platform compatibility via separate scripts for Unix shells and PowerShell

## Usage

### Linux/macOS

```bash
chmod +x setup.sh # Make script executable (only once)
./setup.sh # Run the setup script
```

### Windows PowerShell

```powershell
.\windows_setup.ps1 # Run the setup script directly in PowerShell
```

## Important Notes

- The scripts assume you are running them from your **project root directory**, where your Python `pyproject.toml` or `setup.py` is located.
- If the script installs `uv` during execution, **you must restart your terminal session** for the `uv` command to be available.
- After setup, activate the virtual environment manually in new terminal sessions before running Python commands.

  - **Linux/macOS:**

    ```
    source .venv/bin/activate
    ```

  - **Windows PowerShell:**

    ```
    . .venv\Scripts\Activate.ps1
    ```

## Repository Structure

```
/ (root)
├── setup.sh # Bash script for Linux/macOS
├── windows_setup.ps1 # PowerShell script for Windows
└── README.md # This README file
```

## About the pyproject.toml Setup

This project leverages the modern Python packaging standard based on the pyproject.toml configuration file. The pyproject.toml file centralizes project metadata, build system requirements, dependencies, and tool configurations in a human-readable TOML format.

Using pyproject.toml enables tooling interoperability and simplifies building, installing, and managing Python projects in a standardized way, as endorsed by Python Enhancement Proposals (PEPs) 518, 517, and 621. Most contemporary Python packaging and environment tools, including uv, Poetry, and Hatchling, support or use this format.



## References

- [`uv`](https://astral.sh/uv) — Python environment manager leveraged by these scripts

- [Real Python](https://realpython.com/python-pyproject-toml/): How to Manage Python Projects With pyproject.toml

- [Python Packaging User Guide](https://packaging.python.org/en/latest/specifications/pyproject-toml/): pyproject.toml specification

  