# ZIKARON Desk (kaptonia/zikaron) — signed, append-only evidence ledger anchored
# on Ethereum. Built from source via the upstream flake (Rust, via rust-overlay;
# not cached, so `just up` bumps mean a local compile). Provides `zikaron-desk`
# (GUI) and `zikaron` (CLI + `zikaron mcp`).
{ pkgs, inputs, ... }:
{
  home.packages = [ inputs.zikaron.packages.${pkgs.stdenv.hostPlatform.system}.zikaron ];
}
