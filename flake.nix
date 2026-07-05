{
  description = "recettear-shop — a walkable Godot 4 diorama recreating Recettear's 2007 fixed-function rendering look";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };
        godot = pkgs.godot_4; # 4.6.3-stable — matches the project's engine version
        # Godot writes an import cache (.godot/) on load, so we launch from a fresh
        # writable copy of the project. That makes `nix run` work from anywhere —
        # a local checkout or a remote `nix run github:GemmaExplains/recettear-shop`.
        launcher = name: extra: pkgs.writeShellScript name ''
          set -e
          proj="$(mktemp -d)/recettear-shop"
          cp -r --no-preserve=mode ${self} "$proj"
          exec ${godot}/bin/godot4 --path "$proj" ${extra} "$@"
        '';
      in {
        # `nix run`        -> play the diorama (WASD / arrows walk the shopkeeper)
        # `nix run .#edit` -> open it in the Godot editor
        apps.default = { type = "app"; program = toString (launcher "play-recettear-shop" ""); };
        apps.edit = { type = "app"; program = toString (launcher "edit-recettear-shop" "--editor"); };

        # `nix develop` -> a shell with Godot 4.6 on PATH
        devShells.default = pkgs.mkShell {
          packages = [ godot ];
          shellHook = ''
            echo "recettear-shop — Godot ${godot.version}"
            echo "  play:  godot4 --path ."
            echo "  edit:  godot4 --editor --path ."
          '';
        };

        formatter = pkgs.nixfmt-rfc-style;
      });
}
