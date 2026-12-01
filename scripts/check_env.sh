#!/usr/bin/env bash
# Imprime la versión de cada herramienta del programa; marca las que faltan.
set -euo pipefail

tools=(git make jq shellcheck uv docker kind kubectl terraform aws ansible)
for t in "${tools[@]}"; do
  if command -v "$t" >/dev/null 2>&1; then
    case "$t" in
      kubectl) v=$(kubectl version --client 2>/dev/null | head -n1) ;;
      terraform) v=$(terraform version | head -n1) ;;
      *) v=$("$t" --version 2>&1 | head -n1) ;;
    esac
    printf '%-10s OK   %s\n' "$t" "$v"
  else
    printf '%-10s FALTA (se instala en la semana que lo introduce)\n' "$t"
  fi
done
docker compose version >/dev/null 2>&1 && echo "compose    OK   $(docker compose version)"
