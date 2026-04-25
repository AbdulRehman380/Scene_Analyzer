# rain.ps1 — run main.py using the project's .venv python
# Usage: .\rain.ps1
# This script calls the Python executable inside .venv (if present) and runs main.py

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$venvPython = Join-Path $scriptDir ".venv\Scripts\python.exe"
$mainPy = Join-Path $scriptDir "main.py"

if (-not (Test-Path $mainPy)) {
    Write-Error "main.py not found in $scriptDir"
    exit 1
}

if (Test-Path $venvPython) {
    Write-Output "Using venv python: $venvPython"
    & $venvPython $mainPy
} else {
    Write-Warning ".venv/python not found. Falling back to system 'python' on PATH."
    & python $mainPy
}
