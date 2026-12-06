#!/usr/bin/env bash
# Prints the version of every tool the labs need; exits non-zero if any is missing.
set -u
missing=0
for cmd in git aws terraform docker kubectl python3 jq shellcheck; do
  if command -v "$cmd" >/dev/null 2>&1; then
    case "$cmd" in
      aws)       v=$(aws --version 2>&1) ;;
      terraform) v=$(terraform -version | head -1) ;;
      kubectl)   v=$(kubectl version --client 2>/dev/null | head -1) ;;
      shellcheck) v=$(shellcheck --version | sed -n 2p) ;;
      *)         v=$("$cmd" --version 2>&1 | head -1) ;;
    esac
    printf "OK       %-11s %s\n" "$cmd" "$v"
  else
    printf "MISSING  %s\n" "$cmd"; missing=1
  fi
done
exit $missing
