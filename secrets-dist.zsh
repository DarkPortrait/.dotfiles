# Template for secrets.zsh - tracked in git, so NEVER put real values here.
#
# Setup on a new machine:
#   cp ~/.dotfiles/secrets-dist.zsh ~/.dotfiles/secrets.zsh
#   chmod 600 ~/.dotfiles/secrets.zsh
#   # then fill in the values
#
# secrets.zsh is gitignored and sourced from .zshrc before oh-my-zsh loads. Any
# key you add here should also be added (blank) to this template.

# Per-machine overrides (optional)
# export ZSH_THEME="robbyrussell"

# Git identity for this machine (.gitconfig has none).
export GIT_AUTHOR_NAME=""
export GIT_AUTHOR_EMAIL=""
export GIT_COMMITTER_NAME=""
export GIT_COMMITTER_EMAIL=""

# The gpg key used to sign commits (gpg --list-secret-keys --keyid-format long
# shows it after the algorithm, e.g. 44A788C20614DDD7). Set it explicitly: gpg
# does not resolve the "Name <email>" string git passes as the signer, so
# without this, commits fail with "skipped ... No secret key".
export GIT_CONFIG_COUNT=1
export GIT_CONFIG_KEY_0="user.signingkey"
export GIT_CONFIG_VALUE_0=""

# OpenCode provider keys
export MULTI_MODEL_GATEWAY_API_KEY=""
export DEEPSEEK_CODING_PLAN_API_KEY=""

# Kaneo API credentials (Settings > Account > Developer Settings > API Keys;
# the workspace ID is the segment after /dashboard/workspace/ in the app URL).
# The kaneo MCP signs in with OAuth instead, so these are for direct API calls
# (curl, the Kaneo CLI) rather than for the MCP.
export KANEO_API_KEY=""
export KANEO_WORKSPACE_ID=""
export KANEO_BASE_URL="https://cloud.kaneo.app/api"

# Acctuate Data API admin logins (POST $URL/auth/login)
export AC_DATA_API_DEV_URL=""
export AC_DATA_API_DEV_USER=""
export AC_DATA_API_DEV_PASSWORD=""
export AC_DATA_API_STAGING_URL=""
export AC_DATA_API_STAGING_USER=""
export AC_DATA_API_STAGING_PASSWORD=""

# Resend API key for Data Admin (sending-only). The opencode resend MCP does not
# read it: that server is remote and signs in with OAuth.
export RESEND_API_KEY=""

# Slack MCP (optional): the official Slack MCP server needs an OAuth client from
# an internal Slack app (https://api.slack.com/apps). Leave blank to keep the
# slack server disabled in opencode.jsonc.
export SLACK_MCP_CLIENT_ID=""
export SLACK_MCP_CLIENT_SECRET=""

# Google Sheets MCP (optional): Google's official Sheets MCP server supports no
# dynamic client registration, so it needs an OAuth client from a Google Cloud
# project (see readme.md#opencode-config). Leave blank to keep the sheets
# server disabled in opencode.jsonc.
export GOOGLE_MCP_CLIENT_ID=""
export GOOGLE_MCP_CLIENT_SECRET=""
