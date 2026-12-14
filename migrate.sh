#!/bin/bash
# Migrate Git repo

set -euo pipefail
IFS=$'\n\t'

if (( $# < 2 )); then
	echo "usage: ${0##*/} repo visibility"
	exit 1
fi

source_url=git@ssh.bitbucket.org:djhshih
source_site=bitbucket

dest_url=git@github.com:djhshih

repo=$1
visibility=$2

if [[ ! -d $repo ]]; then
	echo $repo
	git clone $source_url/$repo
	gh repo create $repo --$visibility
	cd $repo
	git remote rename origin $source_site
	git remote add origin $dest_url/$repo
	git push --all -u origin
	cd -
else
	# if repo exists locally, assume that it has been migrated
	echo "Already migrated: " $repo
fi

