# Python environment for ~/bin/agenda-mcp, built once and GC-rooted so the MCP
# starts instantly and doesn't depend on system nixpkgs drift.
#
# Rebuild (e.g. to pick up updates):
#   nix-build ~/bin/agenda-mcp.nix -o ~/.local/share/agenda-mcp/env
let
  pkgs = import <nixpkgs> { };
  py = pkgs.python3.override {
    packageOverrides = self: super: {
      # urllib3-future (caldav -> niquests dep) fails its own test suite on
      # nixpkgs 26.05pre and isn't in the binary cache. Remove once fixed upstream.
      urllib3-future = super.urllib3-future.overridePythonAttrs (_: {
        doCheck = false;
      });
    };
  };
in
py.withPackages (ps: [
  ps.fastmcp
  ps.caldav
  ps.icalendar
])
