{
  description = "selina-tran.com: Zola site and its tooling";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { nixpkgs, ... }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];
      forAll = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
      # Keep in step with ZOLA_VERSION in .github/workflows/deploy.yml.
      zolaVersion = "0.23.6";
    in
    {
      devShells = forAll (pkgs: {
        default = pkgs.mkShell {
          packages = with pkgs; [
            zola
            pre-commit
            oxipng # lossless PNG compression (pre-commit hook)
            typos # spell-check (pre-commit hook)
            lychee # link checker: `lychee public/` after a build
            ffmpeg # scripts/media.sh
            nodejs # npx wrangler (Cloudflare setup, R2 uploads)
          ];
          shellHook = ''
            if [ "$(zola --version | cut -d' ' -f2)" != "${zolaVersion}" ]; then
              echo "warning: zola $(zola --version | cut -d' ' -f2) here, CI uses ${zolaVersion}" >&2
            fi
            # Install the git hooks on first entry.
            if [ -d .git ] && [ ! -f .git/hooks/pre-commit ]; then
              pre-commit install >/dev/null && echo "pre-commit hooks installed"
            fi
          '';
        };
      });
    };
}
