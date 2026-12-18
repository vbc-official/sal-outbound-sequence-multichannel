# Multi-Channel Outbound Cadences Across Email, LinkedIn, and Phone (Chuỗi tiếp cận Outbound đa kênh kết hợp Email, LinkedIn và Điện thoại)

> **Category / Danh mục:** Sales, CRM & Customer Success | **Repository:** `vbc-official/sal-outbound-sequence-multichannel` | **License:** MIT

- **EN:** Designs synchronized multi-channel outbound cadences combining email, phone, and LinkedIn touches over 21-28 days to maximize connect rates with busy B2B decision-makers.
- **VI:** **Chuỗi tiếp cận Outbound đa kênh kết hợp Email, LinkedIn và Điện thoại** - Xây dựng kịch bản tiếp cận chủ động đa kênh đồng bộ giữa email, điện thoại và LinkedIn trong 21-28 ngày để tối đa hóa tỷ lệ kết nối với người ra quyết định B2B bận rộn.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Multi-Channel Outbound Cadences Across Email, LinkedIn, and Phone** (**Chuỗi tiếp cận Outbound đa kênh kết hợp Email, LinkedIn và Điện thoại**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Building repeatable outbound playbooks for SDRs and full-cycle AEs targeting Tier 1 and Tier 2 accounts.
- Improving meeting-booked rates when single-channel email outreach plateaus.
- Coordinating account-based touches across multiple personas within a single target organization.

**Sample Prompts (EN / VI):**
- *"Use `sal-outbound-sequence-multichannel` to execute Multi-Channel Outbound Cadences Across Email, LinkedIn, and Phone for my current project."*
- *"Áp dụng skill `sal-outbound-sequence-multichannel` (Chuỗi tiếp cận Outbound đa kênh kết hợp Email, LinkedIn và Điện thoại) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Multi-Channel Outbound Cadences Across Email, LinkedIn, and Phone."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Multi-channel persistence beats single-channel volume; buyers respond on different channels at different times.
- Every touch should build on a cohesive narrative rather than repeating 'just bumping this to the top of your inbox.'
- Vary touch intensity by account tier: high-research bespoke touches for Tier 1, trigger-personalized templates for Tier 2.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Target Account Tier & Personas** | Tier 1 or Tier 2 designation and 2-3 target buyer personas per account. |
| **Verified Contact Channels** | Validated work email, direct/mobile phone numbers, and active LinkedIn URLs. |
| **Core Messaging Pillars** | 2-3 distinct value angles or customer proof points to rotate across touches. |
| **Sales Engagement Platform Limits** | Daily task capacity per rep and local calling/messaging compliance rules. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Target Account Tier & Personas": "<Tier 1 or Tier 2 designation and 2-3 target buye>",
  "Verified Contact Channels": "<Validated work email, direct/mobile phone number>",
  "Core Messaging Pillars": "<2-3 distinct value angles or customer proof poin>",
  "Sales Engagement Platform Limits": "<Daily task capacity per rep and local calling/me>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Design the 21-to-28-Day Cadence Architecture
  - Map 10-14 touches across Email (5-6), Phone/Voicemail (4-5), and LinkedIn (3-4) spaced thoughtfully over 3-4 weeks.
  - Cluster initial touches (Day 1 Email + LinkedIn view + Day 2 Call) to create immediate name recognition.

### Step 2: Script Channel-Specific Touches
  - Write concise cold call openers (permission-based opener + trigger + 1-sentence problem) and 20-second voicemails pointing to the email.
  - Craft non-pitchy LinkedIn connection notes and short voice/text follow-ups referencing a shared insight.

### Step 3: Rotate Messaging Angles Across Threads
  - Use Thread 1 (Days 1-10) for the primary trigger and problem hypothesis.
  - Start Thread 2 (Days 14-24) with a fresh angle such as a peer benchmark, risk insight, or executive referral.

### Step 4: Configure Auto-Exit and Multi-Threading Rules
  - Set automatic sequence pause triggers upon reply, meeting booked, or opt-out.
  - Enroll 2-3 relevant personas per Tier 1 account staggered by 3-5 days so outreach feels coordinated, not spammy.

### Step 5: Measure Channel Conversion and Optimize
  - Track meetings booked per 100 enrolled prospects, call connect rate, and reply rate by step number.
  - Prune or rewrite any touchpoint showing zero engagement after 200+ executions.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Tier 1 Cadence: 12-14 touches over 25 days with bespoke Day 1 research; Tier 2 Cadence: 10 touches over 21 days.
- Never leave a voicemail without pairing it with an email or LinkedIn touch the same day.
- Stop enrolling additional contacts in an account once a qualified discovery meeting is booked with a decision-maker.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Sending 6 consecutive 'just checking in' emails that add zero new information or value.
- [!] Blasting 10 people at the same company with identical copy on the exact same morning.
- [!] Skipping phone calls entirely out of call reluctance, leaving 50%+ of potential connects untouched.

### Verification Checklist
- [ ] Day-by-day 21-28 day multi-channel cadence blueprint (Email, Phone, LinkedIn).
- [ ] Cold call opener script, voicemail templates, and objection pivots.
- [ ] Two distinct email threads with fresh messaging angles and breakup note.
- [ ] Sequence performance scorecard tracking connect rate, reply rate, and meetings booked.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/sal-outbound-sequence-multichannel.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\sal-outbound-sequence-multichannel` (Windows) or `~/.gemini/config/plugins/sal-outbound-sequence-multichannel` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/sal-outbound-sequence-multichannel/` into `.agents/skills/sal-outbound-sequence-multichannel` or `.claude/skills/sal-outbound-sequence-multichannel`.

### Repository Layout / Cấu trúc tệp
```text
sal-outbound-sequence-multichannel/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/sal-outbound-sequence-multichannel/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
