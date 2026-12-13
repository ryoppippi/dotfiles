{
  pkgs,
  lib,
  config,
  ...
}:
let
  opencodeConfigDir = "${config.xdg.configHome}/opencode";
  checkJsonschema = lib.getExe pkgs.check-jsonschema;
  jq = lib.getExe pkgs.jq;

  settingsFile = builtins.toFile "opencode-settings.json" (builtins.readFile ./settings.json);
  cliSettingsFile = builtins.toFile "opencode-cli.json" (builtins.readFile ./cli.json);

  # OpenCode writes back to its own config (cli.json holds TUI state), so merge
  # the managed keys into a mutable file instead of symlinking a store path.
  mergeJson = name: source: ''
    TARGET="${opencodeConfigDir}/${name}"
    if [ -f "$TARGET" ] && [ ! -L "$TARGET" ]; then
      TEMP_FILE="$(mktemp "${opencodeConfigDir}/.${name}.XXXXXX")"
      if ! ${jq} -s '.[0] * .[1]' "$TARGET" "${source}" > "$TEMP_FILE"; then
        rm -f "$TEMP_FILE"
        exit 1
      fi
      mv "$TEMP_FILE" "$TARGET"
    else
      rm -f "$TARGET"
      cp "${source}" "$TARGET"
      chmod 600 "$TARGET"
    fi
  '';

  validateJson = name: ''
    TARGET="${opencodeConfigDir}/${name}"
    SCHEMA_URL=$(${jq} -r '.["$schema"]' "$TARGET")

    echo "🔍 Validating OpenCode ${name}..."
    # opencode.ai sends no Last-Modified header, so check-jsonschema would keep
    # validating against a stale cached schema forever.
    if ${checkJsonschema} --no-cache --schemafile "$SCHEMA_URL" "$TARGET" 2>&1; then
      echo "✅ OpenCode ${name} validation passed"
    else
      echo "❌ OpenCode ${name} validation failed" >&2
      exit 1
    fi
  '';
in
{
  home.activation.configureOpenCodeSettings = lib.hm.dag.entryAfter [ "linkGeneration" ] ''
    mkdir -p "${opencodeConfigDir}"
    ${mergeJson "opencode.json" settingsFile}
    ${mergeJson "cli.json" cliSettingsFile}
  '';

  home.activation.validateOpenCodeSettings = lib.hm.dag.entryAfter [ "configureOpenCodeSettings" ] ''
    ${validateJson "opencode.json"}
    ${validateJson "cli.json"}
  '';
}
