{
  pkgs,
  directory,
  requireIdentity ? false,
}:
let
  identity = "Apple Development: Ryotaro Kimura (24NNYUUHGN)";
in
pkgs.writeShellApplication {
  name = "sign-codex";
  runtimeInputs = [
    pkgs.coreutils
    pkgs.gnugrep
  ];
  text = ''
    src=${pkgs.llm-agents.codex}/libexec/codex
    dest=${pkgs.lib.escapeShellArg directory}
    identity=${pkgs.lib.escapeShellArg identity}
    if [ "$(cat "$dest/.source" 2>/dev/null)" = "$src" ] \
      && /usr/bin/codesign --verify --strict "$dest/bin/codex" 2>/dev/null; then
      exit 0
    fi

    mkdir -p "$(dirname "$dest")"
    tmp=$(mktemp -d "$dest.XXXXXX")
    trap 'rm -rf "$tmp"' EXIT
    cp -R "$src/." "$tmp/"
    chmod -R u+w "$tmp"
    if /usr/bin/security find-identity -v -p codesigning | grep -qF "\"$identity\""; then
      for bin in "$tmp"/bin/*; do
        /usr/bin/codesign --force --sign "$identity" "$bin"
        /usr/bin/codesign --verify --strict "$bin"
      done
    else
      echo "sign-codex: signing identity '$identity' not found" >&2
      ${if requireIdentity then "exit 1" else ''echo "Keeping the ad-hoc signature" >&2''}
    fi
    echo "$src" > "$tmp/.source"
    rm -rf "$dest"
    mv "$tmp" "$dest"
  '';
}
