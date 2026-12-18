#!/usr/bin/env python3
"""Python runner and input validator for sal-outbound-sequence-multichannel."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "360",
  "slug": "sal-outbound-sequence-multichannel",
  "title": "Multi-Channel Outbound Cadences Across Email, LinkedIn, and Phone",
  "description": "Designs synchronized multi-channel outbound cadences combining email, phone, and LinkedIn touches over 21-28 days to maximize connect rates with busy B2B decision-makers.",
  "category": "Sales, CRM & Customer Success",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Target Account Tier & Personas",
      "detail": "Tier 1 or Tier 2 designation and 2-3 target buyer personas per account."
    },
    {
      "field": "Verified Contact Channels",
      "detail": "Validated work email, direct/mobile phone numbers, and active LinkedIn URLs."
    },
    {
      "field": "Core Messaging Pillars",
      "detail": "2-3 distinct value angles or customer proof points to rotate across touches."
    },
    {
      "field": "Sales Engagement Platform Limits",
      "detail": "Daily task capacity per rep and local calling/messaging compliance rules."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Design the 21-to-28-Day Cadence Architecture",
      "actions": [
        "Map 10-14 touches across Email (5-6), Phone/Voicemail (4-5), and LinkedIn (3-4) spaced thoughtfully over 3-4 weeks.",
        "Cluster initial touches (Day 1 Email + LinkedIn view + Day 2 Call) to create immediate name recognition."
      ]
    },
    {
      "stepTitle": "Script Channel-Specific Touches",
      "actions": [
        "Write concise cold call openers (permission-based opener + trigger + 1-sentence problem) and 20-second voicemails pointing to the email.",
        "Craft non-pitchy LinkedIn connection notes and short voice/text follow-ups referencing a shared insight."
      ]
    },
    {
      "stepTitle": "Rotate Messaging Angles Across Threads",
      "actions": [
        "Use Thread 1 (Days 1-10) for the primary trigger and problem hypothesis.",
        "Start Thread 2 (Days 14-24) with a fresh angle such as a peer benchmark, risk insight, or executive referral."
      ]
    },
    {
      "stepTitle": "Configure Auto-Exit and Multi-Threading Rules",
      "actions": [
        "Set automatic sequence pause triggers upon reply, meeting booked, or opt-out.",
        "Enroll 2-3 relevant personas per Tier 1 account staggered by 3-5 days so outreach feels coordinated, not spammy."
      ]
    },
    {
      "stepTitle": "Measure Channel Conversion and Optimize",
      "actions": [
        "Track meetings booked per 100 enrolled prospects, call connect rate, and reply rate by step number.",
        "Prune or rewrite any touchpoint showing zero engagement after 200+ executions."
      ]
    }
  ],
  "rules": [
    "Tier 1 Cadence: 12-14 touches over 25 days with bespoke Day 1 research; Tier 2 Cadence: 10 touches over 21 days.",
    "Never leave a voicemail without pairing it with an email or LinkedIn touch the same day.",
    "Stop enrolling additional contacts in an account once a qualified discovery meeting is booked with a decision-maker."
  ],
  "pitfalls": [
    "Sending 6 consecutive 'just checking in' emails that add zero new information or value.",
    "Blasting 10 people at the same company with identical copy on the exact same morning.",
    "Skipping phone calls entirely out of call reluctance, leaving 50%+ of potential connects untouched."
  ],
  "checklist": [
    "Day-by-day 21-28 day multi-channel cadence blueprint (Email, Phone, LinkedIn).",
    "Cold call opener script, voicemail templates, and objection pivots.",
    "Two distinct email threads with fresh messaging angles and breakup note.",
    "Sequence performance scorecard tracking connect rate, reply rate, and meetings booked."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
