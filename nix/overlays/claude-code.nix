# Claude Code reads PDFs through poppler's tools, which are not otherwise on PATH.
final: _prev: {
  claude-code = final.symlinkJoin {
    name = "claude-code-${final.llm-agents.claude-code.version}";
    inherit (final.llm-agents.claude-code) version meta;
    paths = [ final.llm-agents.claude-code ];
    nativeBuildInputs = [ final.makeWrapper ];
    postBuild = ''
      wrapProgram $out/bin/claude --prefix PATH : ${final.lib.makeBinPath [ final.poppler-utils ]}
    '';
  };
}
