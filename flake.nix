{
  description = "Мой объединенный flake";

  inputs = {
    # Основной канал пакетов; flake.lock фиксирует конкретную ревизию для воспроизводимых сборок.
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    # SpotX-пакет Spotify; использует тот же nixpkgs, что и система.
    spotx-nix = {
      url = "github:SpotX-Official/SpotX-Nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Home Manager подключён как модуль NixOS, а не собирается отдельно.
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs@{ nixpkgs, home-manager, ... }:
    let
      # Архитектура этого компьютера.
      system = "x86_64-linux";
    in {
      # Имя конфигурации используется в команде сборки: nixos-rebuild switch --flake /etc/nixos#winarowk.
      nixosConfigurations.winarowk = nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = { inherit inputs; };
        modules = [
          ./system
          home-manager.nixosModules.home-manager
        ];
      };
    };
}
