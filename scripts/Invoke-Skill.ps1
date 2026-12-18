<#
.SYNOPSIS
PowerShell runner for standalone skill repository sal-outbound-sequence-multichannel.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/sal-outbound-sequence-multichannel'
)

$ErrorActionPreference = 'Stop'
$SkillId = '360'
$SkillSlug = 'sal-outbound-sequence-multichannel'
$RepoUrl = 'https://github.com/vbc-official/sal-outbound-sequence-multichannel.git'

$RequiredInputs = @(
    @{ Field = 'Target Account Tier & Personas'; Detail = 'Tier 1 or Tier 2 designation and 2-3 target buyer personas per account.' },
    @{ Field = 'Verified Contact Channels'; Detail = 'Validated work email, direct/mobile phone numbers, and active LinkedIn URLs.' },
    @{ Field = 'Core Messaging Pillars'; Detail = '2-3 distinct value angles or customer proof points to rotate across touches.' },
    @{ Field = 'Sales Engagement Platform Limits'; Detail = 'Daily task capacity per rep and local calling/messaging compliance rules.' }
)
$Checklist = @(
    'Day-by-day 21-28 day multi-channel cadence blueprint (Email, Phone, LinkedIn).',
    'Cold call opener script, voicemail templates, and objection pivots.',
    'Two distinct email threads with fresh messaging angles and breakup note.',
    'Sequence performance scorecard tracking connect rate, reply rate, and meetings booked.'
)

$WorkflowSteps = @(
    @{ Step = 'Design the 21-to-28-Day Cadence Architecture'; Actions = @('Map 10-14 touches across Email (5-6), Phone/Voicemail (4-5), and LinkedIn (3-4) spaced thoughtfully over 3-4 weeks.', 'Cluster initial touches (Day 1 Email + LinkedIn view + Day 2 Call) to create immediate name recognition.') },
    @{ Step = 'Script Channel-Specific Touches'; Actions = @('Write concise cold call openers (permission-based opener + trigger + 1-sentence problem) and 20-second voicemails pointing to the email.', 'Craft non-pitchy LinkedIn connection notes and short voice/text follow-ups referencing a shared insight.') },
    @{ Step = 'Rotate Messaging Angles Across Threads'; Actions = @('Use Thread 1 (Days 1-10) for the primary trigger and problem hypothesis.', 'Start Thread 2 (Days 14-24) with a fresh angle such as a peer benchmark, risk insight, or executive referral.') },
    @{ Step = 'Configure Auto-Exit and Multi-Threading Rules'; Actions = @('Set automatic sequence pause triggers upon reply, meeting booked, or opt-out.', 'Enroll 2-3 relevant personas per Tier 1 account staggered by 3-5 days so outreach feels coordinated, not spammy.') },
    @{ Step = 'Measure Channel Conversion and Optimize'; Actions = @('Track meetings booked per 100 enrolled prospects, call connect rate, and reply rate by step number.', 'Prune or rewrite any touchpoint showing zero engagement after 200+ executions.') }
)
$Rules = @(
    'Tier 1 Cadence: 12-14 touches over 25 days with bespoke Day 1 research; Tier 2 Cadence: 10 touches over 21 days.',
    'Never leave a voicemail without pairing it with an email or LinkedIn touch the same day.',
    'Stop enrolling additional contacts in an account once a qualified discovery meeting is booked with a decision-maker.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Multi-Channel Outbound Cadences Across Email, LinkedIn, and Phone'
            Category = 'Sales, CRM & Customer Success'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
