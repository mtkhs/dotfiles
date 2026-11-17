# install.ps1 - Windows dotfiles installer
# Run as Administrator or with Developer Mode enabled (for symlinks)

$DOTFILES = "$env:USERPROFILE\dotfiles"

# Helper: create symlink (file or directory)
function New-Symlink {
    param(
        [string]$Target,
        [string]$Link
    )

    if (Test-Path $Link) {
        $item = Get-Item $Link -Force
        if ($item.LinkType) {
            if (@($item.Target)[0] -eq $Target) {
                Write-Host "  [SKIP] Already linked: $Link"
                return
            }
            # A link holds no data, so a stale one is replaced rather than backed up.
            # Delete() removes the link itself, never the directory it points to.
            Write-Host "  [RELINK] $Link (was -> $(@($item.Target)[0]))"
            $item.Delete()
        } else {
            $backup = "$Link.bak"
            Write-Host "  [BACKUP] $Link -> $backup"
            Move-Item -Path $Link -Destination $backup -Force
        }
    }

    $parentDir = Split-Path -Parent $Link
    if (-not (Test-Path $parentDir)) {
        New-Item -ItemType Directory -Path $parentDir -Force | Out-Null
    }

    New-Item -ItemType SymbolicLink -Path $Link -Target $Target | Out-Null
    Write-Host "  [LINK] $Link -> $Target"
}

Write-Host "=== Windows dotfiles installer ==="
Write-Host ""

# --------------------------------------------------
# Symlinks: Windows-specific files
# --------------------------------------------------
Write-Host "[Windows configs]"
New-Symlink "$DOTFILES\windows\.wslconfig"                     "$env:USERPROFILE\.wslconfig"
New-Symlink "$DOTFILES\windows\.config\wezterm\wezterm.lua"    "$env:USERPROFILE\.config\wezterm\wezterm.lua"
New-Symlink "$DOTFILES\windows\.psmux.conf"                    "$env:USERPROFILE\.psmux.conf"

# --------------------------------------------------
# Symlinks: Shared dotfiles
# --------------------------------------------------
Write-Host ""
Write-Host "[Shared configs]"
New-Symlink "$DOTFILES\.gitconfig"                             "$env:USERPROFILE\.gitconfig"
New-Symlink "$DOTFILES\.config\git"                            "$env:USERPROFILE\.config\git"
New-Symlink "$DOTFILES\.config\nvim"                           "$env:USERPROFILE\AppData\Local\nvim"

# --------------------------------------------------
# PowerShell profile
# --------------------------------------------------
Write-Host ""
Write-Host "[PowerShell profile]"
$psProfileSource = "$DOTFILES\windows\Microsoft.PowerShell_profile.ps1"
if (Test-Path $psProfileSource) {
    # PowerShell 7.x
    New-Symlink $psProfileSource "$env:USERPROFILE\Documents\PowerShell\Microsoft.PowerShell_profile.ps1"
    # Windows PowerShell 5.x
    New-Symlink $psProfileSource "$env:USERPROFILE\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1"
} else {
    Write-Host "  [SKIP] $psProfileSource not found"
}

# --------------------------------------------------
# psmux ppm
# --------------------------------------------------
Write-Host ""
Write-Host "[psmux ppm]"
$psmuxPlugins = "$env:USERPROFILE\.psmux\plugins"
if (Test-Path "$psmuxPlugins\ppm") {
    Write-Host "  [SKIP] Already installed: ppm"
} else {
    # ppm lives in the psmux-plugins monorepo, so only its subdirectory is copied out.
    Write-Host "  [INSTALL] ppm..."
    $clone = Join-Path ([System.IO.Path]::GetTempPath()) "psmux-plugins-$PID"
    & git clone --depth 1 https://github.com/psmux/psmux-plugins.git $clone
    New-Item -ItemType Directory -Path $psmuxPlugins -Force | Out-Null
    Copy-Item -Path "$clone\ppm" -Destination "$psmuxPlugins\ppm" -Recurse
    Remove-Item -Path $clone -Recurse -Force
    Write-Host "  [INSTALL] ppm plugins..."
    & pwsh -NoProfile -File "$psmuxPlugins\ppm\scripts\install_plugins.ps1"
}

# --------------------------------------------------
# git hooks
# --------------------------------------------------
Write-Host ""
Write-Host "[git hooks]"
& git -C $DOTFILES config --local core.hooksPath .githooks
Write-Host "  [SET] core.hooksPath -> .githooks"

# --------------------------------------------------
# Claude
# --------------------------------------------------
Write-Host ""
Write-Host "[Claude]"
$claudeDest = "$env:USERPROFILE\.claude"
if (Test-Path $claudeDest) {
    Write-Host "  [UPDATE] Copying .claude -> $claudeDest"
} else {
    Write-Host "  [COPY] .claude -> $claudeDest"
}
New-Item -ItemType Directory -Path $claudeDest -Force | Out-Null
Copy-Item -Path "$DOTFILES\.claude\*" -Destination $claudeDest -Recurse -Force

Write-Host ""
Write-Host "=== Done ==="
