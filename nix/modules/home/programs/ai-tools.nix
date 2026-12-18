{ pkgs, ... }:
{
  home.packages = [
    pkgs.llm-agents.antigravity-cli
    pkgs.llm-agents.cursor-agent
    pkgs.llm-agents.opencode
    pkgs.llm-agents.pi
    pkgs.t3-limits
  ];
}
