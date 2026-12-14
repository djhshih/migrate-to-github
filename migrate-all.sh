#!/bin/bash
# 

set -euo pipefail
IFS=$'\n\t'

key=~/.ssh/id_ed25519

eval "$(ssh-agent -s)"
ssh-add $key
trap 'eval "$(ssh-agent -k)"' EXIT

for row in $(grep -v '^#' repos.txt); do
	# use space as delimiter to separate columns
	IFS=' ' read -r repo visibility <<< "$row"
	./migrate.sh $repo $visibility
done

