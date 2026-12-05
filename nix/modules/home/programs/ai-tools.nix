{ pkgs, ... }:
{
  home.packages = [
    pkgs.llm-agents.grok
    pkgs.llm-agents.pi
    pkgs.t3-limits
  ];
}
