#!/usr/bin/env bash
set -euo pipefail

DRY_RUN=false
REPO=""

usage() {
  cat <<'EOF'
Usage: gh-scrum-setup.sh [--repo OWNER/REPO] [--dry-run] [-h|--help]

Idempotently creates or updates all Solo Scrum labels
on a GitHub repository using `gh label create --force`.

Options:
  --repo OWNER/REPO   Target GitHub repository (defaults to current git remote)
  --dry-run           Print the `gh label create` commands without executing them
  -h, --help          Show this help message
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --dry-run)
      DRY_RUN=true
      shift
      ;;
    --repo)
      if [[ $# -lt 2 || -z "${2:-}" ]]; then
        echo "Error: --repo requires an OWNER/REPO argument." >&2
        exit 1
      fi
      REPO="$2"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Error: Unknown option: $1" >&2
      usage >&2
      exit 1
      ;;
  esac
done

if [[ "$DRY_RUN" == false ]]; then
  if ! command -v gh >/dev/null 2>&1; then
    echo "Error: GitHub CLI (`gh`) is not installed or not on PATH." >&2
    exit 1
  fi

  if [[ -n "$REPO" ]]; then
    if ! gh repo view "$REPO" --json nameWithOwner >/dev/null 2>&1; then
      echo "Error: Unable to access repository '$REPO'. Check `gh auth status` and repository name." >&2
      exit 1
    fi
  else
    if ! gh repo view --json nameWithOwner >/dev/null 2>&1; then
      echo "Error: No GitHub repository found for this directory (or `gh` is not authenticated)." >&2
      echo "Hint: Connect a remote (`gh repo create` or `git remote add origin ...`), or pass `--repo OWNER/REPO`." >&2
      exit 1
    fi
  fi
fi

# Format: "name|color|description"
LABELS=(
  # Status (mutually exclusive)
  "status:not-in-milestone|EDEDED|Deferred or future-release item not targeted for the current milestone"
  "status:backlog|D4C5F9|Current-milestone backlog item not yet pulled into a sprint"
  "status:sprint-backlog|0E8A16|DoR-verified item committed to the active sprint and awaiting start"
  "status:in-progress|1D76DB|Actively being worked on (subject to WIP limit)"
  "status:in-review|FBCA04|Implementation complete; awaiting PR merge or DoD verification"

  # Priority (mutually exclusive)
  "priority:P0|B60205|Critical / urgent priority"
  "priority:P1|D93F0B|High priority"
  "priority:P2|FBCA04|Normal / medium priority"
  "priority:P3|C2E0C6|Low / nice-to-have priority"
)

for entry in "${LABELS[@]}"; do
  IFS='|' read -r name color desc <<< "$entry"
  cmd=(gh label create "$name" --color "$color" --description "$desc" --force)
  if [[ -n "$REPO" ]]; then
    cmd+=(-R "$REPO")
  fi

  if [[ "$DRY_RUN" == true ]]; then
    printf '%q ' "${cmd[@]}"
    printf '\n'
  else
    "${cmd[@]}"
  fi
done

if [[ "$DRY_RUN" == true ]]; then
  echo "# Dry run complete: ${#LABELS[@]} labels printed."
else
  echo "Provisioned ${#LABELS[@]} Solo Scrum labels successfully."
fi
