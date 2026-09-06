#!/bin/sh
set -eu

skill_dir=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
resume_dir="$skill_dir/resume"
build_dir=$(mktemp -d)
trap 'rm -rf "$build_dir"' EXIT HUP INT TERM

export SOURCE_DATE_EPOCH=0
tectonic --keep-logs --outdir "$build_dir" "$resume_dir/resume.tex"
test -f "$build_dir/resume.pdf"
cp "$build_dir/resume.pdf" "$resume_dir/resume.pdf"
