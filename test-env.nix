let
  pkgs = import <nixpkgs> {};
  runId = builtins.getEnv "GITHUB_RUN_ID";
in
  pkgs.runCommand "test-env" {} ''
    echo "RUN_ID: ${runId}" > $out
  ''
