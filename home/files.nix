# ~/.config 配下へ張る設定ファイル。
# mkOutOfStoreSymlink でリポジトリの作業ツリーを直接指すので、編集が即反映され、bats テストの前提も変わらない。
# 世代を戻してもリンクが戻るだけで、リポジトリ側の内容は戻らない
{ config, dotfileDir, ... }:
let
  link = path: config.lib.file.mkOutOfStoreSymlink "${dotfileDir}/${path}";
in
{
  xdg.configFile = {
    # ~/.config/direnv は home-manager が lib/ を書くので、ディレクトリごとではなくファイル単位で張る
    "direnv/direnv.toml".source = link "config/direnv/direnv.toml";
    "git".source = link "config/git";
    "vim".source = link "config/vim";
    # ~/.config/pup は pup 自身が sessions.json とトークンファイルを書くので、ディレクトリごとではなく config.yaml だけ張る
    "pup/config.yaml".source = link "config/pup/config.yaml";
    # wget は HSTS のキャッシュを既定で ~/.wget-hsts に書く。wgetrc は環境変数を展開しないので、
    # 絶対パスを埋めて生成する。場所は WGETRC (home/zsh.nix) で渡す
    "wgetrc".text = ''
      hsts-file = ${config.xdg.dataHome}/wget-hsts
    '';
  };
}
