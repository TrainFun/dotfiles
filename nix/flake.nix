{
  description = "我的常用工具";

  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

  outputs = { nixpkgs, ... }:
    let
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
    in {
      packages.x86_64-linux.default = pkgs.buildEnv {
        name = "my-tools";
        paths = with pkgs; [
          fd
          fzf
          lazygit
          neovim
          pfetch
          timg
          tmux
        ];
      };
    };
}
