#!/bin/bash
# Run the README block in a conditional, using this checkout as the download.
set -eu
cd "$(dirname "$0")/.."
export source_dir=$PWD
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export HOME=$work/home
mkdir "$HOME" "$work/first" "$work/second"
sed -n '/^### Install$/,/^)$/p' README.md | sed -n '/^($/,$p' |
    sed 's@https://github.com/BackendCat/agent-skills@"$source_dir"@; $s/$/ \&\& echo installed/' > "$work/install.sh"

cd "$work/first"
bash ../install.sh
file=$HOME/.claude/skills/auditing-seams-and-lifetime/SKILL.md
cmp "$source_dir/skills/auditing-seams-and-lifetime/SKILL.md" "$file"
printf 'mine\n' > "$file"

cd "$work/second"
if bash ../install.sh; then
    echo "The install succeeded over an existing skill." >&2
    exit 1
fi
printf 'mine\n' | cmp - "$file"
