#!/usr/bin/env bash
# list-options.sh - helper script to listup options of markitdown.
# Copyright 2026 (c) Koichi OKADA. All right reserved.
# This script is distributed under the MIT license.

function opt_tsv ()
{
  sed -nE 's/,\s*/|/g;s/^\s{2}(-[-a-z]+(\|-[-a-z]+)*)(\s+([_A-Z]+))?(\s+.*)?/\1\t\4/gp'
}

readarray -t OPTS < <(./markitdown --help | opt_tsv)

printf "%s\n" "${OPTS[@]}"
echo

for n in {1..2}; do
  echo "nparams: $n"
  SEP=""
  for i in "${OPTS[@]}"; do
    [[ "$i" =~ $'\t'[_A-Z]+ ]] \
    && i=( "${i%$'\t'*}" "${i#*$'\t'}" ) \
    || i=( "${i%$'\t'*}" )

    (( n == ${#i[@]} )) && {
      printf '%s%s' "$SEP" "$i"
      SEP="|"
    }
  done
  printf "\n\n"
done
