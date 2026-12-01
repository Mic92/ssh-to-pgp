{ self, ... }:
{
  perSystem =
    { pkgs, ... }:
    let
      treefmt = pkgs.treefmt.withConfig {
        runtimeInputs = [
          pkgs.deadnix
          pkgs.gofumpt
          pkgs.mdformat
          pkgs.nixfmt-rs
          pkgs.yamlfmt
        ];
        settings.formatter = {
          deadnix = {
            command = "deadnix";
            options = [ "--edit" ];
            includes = [ "*.nix" ];
          };
          gofumpt = {
            command = "gofumpt";
            options = [ "-w" ];
            includes = [ "*.go" ];
            excludes = [ "vendor/*" ];
          };
          mdformat = {
            command = "mdformat";
            includes = [ "*.md" ];
          };
          nixfmt = {
            command = "nixfmt";
            includes = [ "*.nix" ];
          };
          yamlfmt = {
            command = "yamlfmt";
            includes = [
              "*.yaml"
              "*.yml"
            ];
          };
        };
      };
    in
    {
      formatter = treefmt;
      checks.treefmt = treefmt.check self;
    };
}
