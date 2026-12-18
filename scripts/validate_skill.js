#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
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
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };
