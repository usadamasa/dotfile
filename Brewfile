# 日常使いの CLI は home-manager (home/packages.nix)、このリポジトリの開発ツールは flake.nix の devShell に置く。
# ここには nixpkgs に無いか、nixpkgs 版では足りないもののみ残す
# (gnu-sed は nixpkgs だと macOS の sed を接頭辞なしで隠す。pup (DataDog/pup) は nixpkgs の datadog-pup が古い)
brew "crit"
brew "git-now"
brew "gnu-sed"
brew "pup"
cask "font-cica"
cask "font-hack-nerd-font"
cask "font-noto-sans-cjk-jp"

# 業務端末だけで使い、nixpkgs 版では足りないもの (databricks は古く、envoy は darwin 非対応、tfenv は store へ書き込めない)
if ENV["USER"] == "masaru_uchida"
  tap "databricks/tap"
  brew "databricks/tap/databricks"
  brew "envoy"
  brew "tfenv"
end

# 以下は Homebrew で管理しない (更新のたびに sudo パスワードを要求されるため)。
# 各アプリ自身のインストーラと自動更新に任せる。
#   - chatgpt             : https://chatgpt.com/ から .dmg
#   - claude (Desktop)    : https://claude.ai/download から .dmg
#   - claude-code         : curl -fsSL https://claude.ai/install.sh | bash
#   - codex               : npm i -g @openai/codex
#   - nix                 : bootstrap.sh (Determinate Nix のインストーラ)
#   - jetbrains-toolbox   : https://www.jetbrains.com/toolbox-app/ から .dmg
#   - visual-studio-code  : https://code.visualstudio.com/ から .zip
