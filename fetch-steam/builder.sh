#!/bin/bash
# shellcheck source=/dev/null
if [ -e .attrs.sh ]; then source .attrs.sh; fi
source "${stdenv:?}/setup"

# Hack to prevent DepotDownloader from crashing trying to write to
# ~/.local/share/
export HOME
HOME=$(mktemp -d)

args=(
	-app "${appId:?}"
	-depot "${depotId:?}"
	-manifest "${manifestId:?}"
)

if [ -n "$branch" ]; then
	args+=(-beta "$branch")
fi

if [ -n "$debug" ]; then
	args+=(-debug)
fi

if [ -n "$filelist" ]; then
	args+=(-filelist "$filelist")
fi

if [ -n "$STEAM_PASSWORD" ]; then
	args+=(-password "$STEAM_PASSWORD" -remember-password)
fi
if [ -n "$STEAM_USERNAME" ]; then
	args+=(-username "$STEAM_USERNAME")
fi

DepotDownloader \
	"${args[@]}" \
	-dir "${out:?}"
rm -rf "${out:?}/.DepotDownloader"
