{
  description = "Мой объединенный flake";

  inputs = {

    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    #spotify без телеметрии
    spotx-nix = {
      url = "github:SpotX-Official/SpotX-Nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    #один nixpkgs на всю систему, чтобы не тянуть второй инстанс
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{ nixpkgs, home-manager, ... }:
    {
      formatter.x86_64-linux =
        let
          pkgs = nixpkgs.legacyPackages.x86_64-linux;
        in
        pkgs.writeShellApplication {
          name = "nixfmt";
          runtimeInputs = [ pkgs.nixfmt ];
          text = ''
            flags=()
            files=()
            for arg in "$@"; do
              case "$arg" in
                -*) flags+=("$arg") ;;
                *) files+=("$arg") ;;
              esac
            done
            if [ "''${#files[@]}" -eq 0 ]; then
              while IFS= read -r -d "" file; do
                files+=("$file")
              done < <(find . -path ./.git -prune -o -name '*.nix' -print0)
            fi
            exec nixfmt "''${flags[@]}" "''${files[@]}"
          '';
        };

      nixosConfigurations.winarowk = nixpkgs.lib.nixosSystem {

        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          ./system
          home-manager.nixosModules.home-manager
        ];
      };
    };
}
