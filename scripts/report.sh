#!/bin/bash
# Wywołanie: bash scripts/report.sh <KATALOG>
# Przykład: bash scripts/report.sh data/
set -Eeuo pipefail 

DIR=${1:-} #zmienna DIR - pierwszy wprowadzony argument 
if [[ -z "$DIR" ]]; then #jeśli nie wprowadzono
  echo "Wprowadź <KATALOG>!" >&2 #komunikat
  exit 2 #zakończenie 
fi 

if [[ ! -d "$DIR" ]]; then  #jeśli DIR nie jest katalogiem
  echo "Taki katalog nie istnieje!" >&2 #komunikat
  exit 1 #zakończenie
fi 

echo "$(date +%F\ %T)" #data w wymaganym formacie

echo "TOP 5 największych podkatalogów"

du -sh "$DIR"/* 2>/dev/null | sort -h | tail -5 #wypisanie top 5 podkatalogów w <KATALOG> w wymaganym formacie




