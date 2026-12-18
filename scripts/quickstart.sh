#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="360"
SKILL_SLUG="sal-outbound-sequence-multichannel"
REPO_URL="https://github.com/vbc-official/sal-outbound-sequence-multichannel.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Target Account Tier & Personas" "Tier 1 or Tier 2 designation and 2-3 target buyer personas per account."
  printf '  - %s: %s\n' "Verified Contact Channels" "Validated work email, direct/mobile phone numbers, and active LinkedIn URLs."
  printf '  - %s: %s\n' "Core Messaging Pillars" "2-3 distinct value angles or customer proof points to rotate across touches."
  printf '  - %s: %s\n' "Sales Engagement Platform Limits" "Daily task capacity per rep and local calling/messaging compliance rules."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Day-by-day 21-28 day multi-channel cadence blueprint (Email, Phone, LinkedIn)."
  printf '%s\n' "2. [ ] Cold call opener script, voicemail templates, and objection pivots."
  printf '%s\n' "3. [ ] Two distinct email threads with fresh messaging angles and breakup note."
  printf '%s\n' "4. [ ] Sequence performance scorecard tracking connect rate, reply rate, and meetings booked."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
