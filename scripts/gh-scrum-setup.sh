#!/usr/bin/env bash
set -euo pipefail

DRY_RUN=false
REPO=""

usage() {
  cat <<'EOF'
Usage: gh-scrum-setup.sh [--repo OWNER/REPO] [--dry-run] [-h|--help]

Idempotently creates or updates all Solo Scrum and 6-stage Agile Lifecycle labels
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
  "status:inbox|EDEDED|Raw unrefined idea awaiting triage"
  "status:backlog|D4C5F9|Triaged backlog item not yet meeting Definition of Ready"
  "status:ready|0E8A16|Refined, estimated (<= 8 pts), and ready for Sprint Planning"
  "status:in-progress|1D76DB|Actively being worked on (subject to WIP limit)"
  "status:in-review|FBCA04|Implementation complete; awaiting PR merge or DoD verification"

  # Priority (mutually exclusive)
  "priority:P0|B60205|Critical / urgent priority"
  "priority:P1|D93F0B|High priority"
  "priority:P2|FBCA04|Normal / medium priority"
  "priority:P3|C2E0C6|Low / nice-to-have priority"

  # Type (mutually exclusive)
  "type:story|0075CA|User-facing feature or capability"
  "type:bug|D73A4A|Defect or broken behavior"
  "type:chore|BFDADC|Maintenance, refactoring, or infrastructure task"
  "type:spike|5319E7|Timeboxed technical research or investigation"

  # Story Points (mutually exclusive)
  "pts:1|E6F4EA|1 story point (trivial / < 2h)"
  "pts:2|CEEAD6|2 story points (small / half day)"
  "pts:3|A8DAB5|3 story points (medium / ~1 day)"
  "pts:5|5BB974|5 story points (large / 2-3 days)"
  "pts:8|1E8E3E|8 story points (very large / max sprintable size)"

  # Flags (additive)
  "blocked|E11D48|Work is blocked by an external dependency or unresolved question"
  "carryover|F97316|Carried over from a previous sprint"

  # Lifecycle Stage (optional, mutually exclusive)
  "stage:concept|C5DEF5|Stage 1 (Concept): ideation, discovery, feasibility, or product vision"
  "stage:inception|BFD4F2|Stage 2 (Inception): architecture, setup, scaffolding, or MVP seeding"
  "stage:iteration|1D76DB|Stage 3 (Iteration): sprint delivery work (optional when milestoned)"
  "stage:release|0E8A16|Stage 4 (Release): QA hardening, packaging, docs, or deployment"
  "stage:maintenance|FBCA04|Stage 5 (Maintenance): production ops, monitoring, hotfixes, or upkeep"
  "stage:retirement|6E7781|Stage 6 (Retirement): deprecation, migration, decommissioning, or archival"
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
  echo "Provisioned ${#LABELS[@]} Solo Scrum & Agile Lifecycle labels successfully."
fi
