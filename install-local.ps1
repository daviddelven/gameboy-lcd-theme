# PowerShell — Install locally (no build required)

$dest = "$env:USERPROFILE\.vscode-oss\extensions\gameboy-lcd-theme-1.0.0"

# Remove old version if exists
if (Test-Path $dest) {
    Remove-Item -Path $dest -Recurse -Force
}

# Copy extension
Copy-Item -Path "." -Destination $dest -Recurse -Force

# Restart VS Codium, then: Ctrl+K Ctrl+T → select "Game Boy LCD"
