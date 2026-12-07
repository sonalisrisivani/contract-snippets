#!/usr/bin/env bash
set -euo pipefail

files=()
while IFS= read -r path; do
    path=${path%$'\r'}
    if [[ -n ${path//[[:space:]]/} ]]; then
        files+=("$path")
    fi
done <<< "$CONTRACT_SNIPPETS_MARKDOWN"

if [[ -z $CONTRACT_SNIPPETS_SPEC || ${#files[@]} -eq 0 ]]; then
    echo "Provide a spec path and at least one Markdown path." >&2
    exit 2
fi

# Use a fresh install from the referenced action revision in each invocation.
scratch=$(mktemp -d "${RUNNER_TEMP:-${TMPDIR:-/tmp}}/contract-snippets.XXXXXX")
trap 'rm -rf -- "$scratch"' EXIT
mkdir "$scratch/source"
cp -- "$GITHUB_ACTION_PATH/"{pyproject.toml,README.md,contract_snippets.py} "$scratch/source/"
python -m venv "$scratch/venv"
"$scratch/venv/bin/python" -m pip install --disable-pip-version-check "$scratch/source"
"$scratch/venv/bin/contract-snippets" --spec "$CONTRACT_SNIPPETS_SPEC" -- "${files[@]}"
