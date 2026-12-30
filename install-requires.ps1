# install-requires.ps1 - Windows dependencies installer (winget)

Write-Host "Install dependencies"

# --------------------------------------------------
# winget packages
# --------------------------------------------------
# PowerShell profile: eza / bat / ripgrep / delta / fzf / less / nvim
# configs: wezterm (windows/.config/wezterm), git (.gitconfig), nvim (.config/nvim), psmux (windows/.psmux.conf)
$packages = @(
    "Microsoft.PowerShell"
    "wez.wezterm.nightly"
    "Git.Git"
    "GitHub.cli"
    "GNU.Wget2"
    "cURL.cURL"
    "jftuga.less"
    "uutils.coreutils"
    "eza-community.eza"
    "sharkdp.bat"
    "dandavison.delta"
    "BurntSushi.ripgrep.MSVC"
    "junegunn.fzf"
    "Neovim.Neovim"
    "OpenJS.NodeJS.LTS"
    "jdx.mise"
    "marlocarlo.psmux"
)

foreach ($id in $packages) {
    winget install -e --id $id --accept-source-agreements --accept-package-agreements
}

# --------------------------------------------------
# Claude Code
# --------------------------------------------------
irm https://claude.ai/install.ps1 | iex

# required CLIs (~/.claude/rules/tools.md)
npm install -g agent-browser

# MCP servers
uv tool install git+https://github.com/oraios/serena
claude mcp add serena -s user -- serena start-mcp-server --context claude-code --enable-web-dashboard false
claude mcp add context7 -s user -- npx -y '@upstash/context7-mcp@latest'
claude mcp add playwright -s user -- npx -y '@playwright/mcp@latest'

# plugins
claude plugin install frontend-design@claude-plugins-official
claude plugin install superpowers@claude-plugins-official
