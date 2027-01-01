{ pkgs, lib, ... }:

let
  # Official Laravel CLI (laravel/cli-releases), not Herd and not the Composer installer.
  laravel-cli = pkgs.stdenv.mkDerivation (finalAttrs: {
    pname = "laravel-cli";
    version = "0.5.5";

    src = pkgs.fetchurl {
      url = "https://github.com/laravel/cli-releases/releases/download/v${finalAttrs.version}/laravel-cli-x86_64-unknown-linux-gnu.tar.xz";
      hash = "sha256-0MOlJqQJ4uB4wSom8djfJYvUpZ0126C9CbYxGbgNHmA=";
    };

    nativeBuildInputs = [ pkgs.autoPatchelfHook ];
    buildInputs = [ pkgs.stdenv.cc.cc.lib ];

    installPhase = ''
      runHook preInstall
      mkdir -p $out/bin
      install -m755 laravel $out/bin/laravel
      runHook postInstall
    '';

    meta = {
      description = "Official Laravel CLI";
      homepage = "https://laravel.com/rust/docs/installation";
      license = lib.licenses.mit;
      platforms = [ "x86_64-linux" ];
    };
  });
in
{
  # Tooling for a Laravel Rust app on SQLite. No database service, no secrets.
  # https://devenv.sh/languages/
  languages.rust = {
    enable = true;
    # nixpkgs rustc is past the Laravel Rust floor (1.99). Avoid a second toolchain.
    channel = "nixpkgs";
    lsp.enable = false;
  };

  languages.javascript = {
    enable = true;
    # 22.18+ is the line Laravel Rust accepts on the 22 series.
    package = pkgs.nodejs_22;
    npm.enable = true;
    lsp.enable = false;
  };

  # https://devenv.sh/packages/
  packages = [
    pkgs.git
    pkgs.sqlite
    laravel-cli
  ];
}
