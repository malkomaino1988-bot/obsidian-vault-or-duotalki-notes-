# setup-duotalki-obsidian.ps1
# Creates a Duotalki Obsidian command center in the current directory.
# Safe to rerun: folders are created only if missing, files are created only if missing.

$ErrorActionPreference = "Stop"

function Ensure-Directory {
    param(
        [Parameter(Mandatory = $true)]
        [string]$Path
    )

    if (-not (Test-Path -LiteralPath $Path)) {
        New-Item -ItemType Directory -Path $Path | Out-Null
    }
}

function Ensure-File {
    param(
        [Parameter(Mandatory = $true)]
        [string]$Path,
        [Parameter(Mandatory = $true)]
        [string]$Content
    )

    if (-not (Test-Path -LiteralPath $Path)) {
        $parent = Split-Path -Parent $Path
        if ($parent -and -not (Test-Path -LiteralPath $parent)) {
            New-Item -ItemType Directory -Path $parent | Out-Null
        }
        Set-Content -LiteralPath $Path -Value $Content -Encoding ASCII
    }
}

# Work in the current directory.
$VaultRoot = Get-Location

# Folder structure.
$folders = @(
    "00-Dashboard",
    "01-Roadmap",
    "02-Bugs",
    "03-Features",
    "04-Claude-Prompts",
    "05-AI-Systems",
    "06-Payments",
    "07-Frontend",
    "08-Backend",
    "09-Classroom",
    "10-Database",
    "11-Admin",
    "12-Marketing",
    "13-Release-Logs",
    "99-Templates"
)

foreach ($folder in $folders) {
    Ensure-Directory -Path (Join-Path $VaultRoot $folder)
}

# Starter note contents.
$duotalkiHQ = @'
# Duotalki HQ

## Command Center
- [[Product Roadmap]]
- [[Bug Tracker]]
- [[Feature Ideas]]
- [[Prompt Vault]]
- [[AI Teacher Matching]]
- [[Payments Architecture]]
- [[UI UX Notes]]
- [[Backend Architecture]]
- [[Duotalki Classroom]]
- [[Database Notes]]
- [[Admin Dashboard]]
- [[Launch Plan]]
- [[Release Log]]

## Current Work
- Current priority:
- In progress:
- Blockers:
- Next ship:

## Active Bugs
- Review [[Bug Tracker]]
- Top bug:
- Repro status:
- Owner:
- Fix target:

## AI Systems
- Matching: [[AI Teacher Matching]]
- Claude prompts: [[Prompt Vault]]
- Current AI objective:
- AI risks:
- AI experiments:

## Payments
- Architecture: [[Payments Architecture]]
- Current payment objective:
- Open payment issues:
- Monitoring notes:

## Launch
- Plan: [[Launch Plan]]
- Current launch phase:
- Key risks:
- Next milestone:

## Weekly Focus
- Product:
- Engineering:
- Growth:
- Operations:

## Quick Links
- [[Feature Template]]
- [[Bug Template]]
- [[Claude Prompt Template]]
- [[Release Log Template]]
'@

$productRoadmap = @'
# Product Roadmap

## Now
- Priority 1:
- Priority 2:
- Priority 3:

## Next
- Feature:
- Outcome:
- Owner:

## Later
- Big bet:
- Dependency:
- Notes:

## Links
- [[Duotalki HQ]]
- [[Feature Ideas]]
- [[Release Log]]
'@

$bugTracker = @'
# Bug Tracker

## Critical
- Bug:
- Impact:
- Owner:
- Status:

## High
- Bug:
- Impact:
- Owner:
- Status:

## Medium
- Bug:
- Impact:
- Owner:
- Status:

## Low
- Bug:
- Impact:
- Owner:
- Status:

## Workflow
- Use [[Bug Template]]
- Link fixes to [[Release Log]]
- Review priorities from [[Duotalki HQ]]
'@

$featureIdeas = @'
# Feature Ideas

## Inbox
- Idea:
- Problem:
- Value:

## Prioritized
- Feature:
- Why now:
- Owner:

## Parked
- Feature:
- Reason parked:

## Links
- [[Product Roadmap]]
- [[Feature Template]]
- [[Duotalki HQ]]
'@

$promptVault = @'
# Prompt Vault

## Core Product Prompts
- Prompt:
- Use case:
- Output type:

## Debug Prompts
- Prompt:
- Best for:
- Notes:

## Planning Prompts
- Prompt:
- Best for:
- Notes:

## Reusable Template
- [[Claude Prompt Template]]

## Links
- [[Duotalki HQ]]
- [[AI Teacher Matching]]
'@

$aiTeacherMatching = @'
# AI Teacher Matching

## Goal
Describe how Duotalki matches students to tutors.

## Inputs
- Student intent
- Budget
- Availability
- Language goals
- Tutor quality signals

## Ranking Notes
- Primary signals:
- Secondary signals:
- Tie breakers:

## Open Questions
- Question:
- Owner:
- Status:

## Links
- [[Prompt Vault]]
- [[Backend Architecture]]
- [[Database Notes]]
- [[Duotalki HQ]]
'@

$paymentsArchitecture = @'
# Payments Architecture

## Overview
Document wallet, checkout, fees, refunds, and payout rules.

## Core Flows
- Top up
- Lesson payment
- Package payment
- Refund
- Teacher payout

## Risks
- Reconciliation
- Fraud
- Currency handling
- Failed payment recovery

## Open Work
- Task:
- Owner:
- Status:

## Links
- [[Backend Architecture]]
- [[Database Notes]]
- [[Admin Dashboard]]
- [[Duotalki HQ]]
'@

$uiUxNotes = @'
# UI UX Notes

## Current Focus
- Surface:
- Problem:
- Goal:

## Mobile
- Issue:
- Fix idea:

## Desktop
- Issue:
- Fix idea:

## Design Notes
- Colors
- Spacing
- Trust signals
- CTA clarity

## Links
- [[Feature Ideas]]
- [[Product Roadmap]]
- [[Duotalki HQ]]
'@

$backendArchitecture = @'
# Backend Architecture

## Services
- Auth
- Booking
- Payments
- Messaging
- AI
- Admin

## Current Notes
- Service:
- Responsibility:
- Risk:

## Open Backend Work
- Task:
- Owner:
- Status:

## Links
- [[Payments Architecture]]
- [[Database Notes]]
- [[AI Teacher Matching]]
- [[Duotalki HQ]]
'@

$duotalkiClassroom = @'
# Duotalki Classroom

## Scope
Track classroom video, audio, recording, chat, and lesson flow.

## Current Work
- Feature:
- Status:
- Owner:

## Risks
- Device support
- Reconnect flow
- Recording consent
- Live lesson stability

## Links
- [[Backend Architecture]]
- [[UI UX Notes]]
- [[Bug Tracker]]
- [[Duotalki HQ]]
'@

$databaseNotes = @'
# Database Notes

## Core Domains
- Users
- Tutors
- Lessons
- Packages
- Wallet
- Messages
- AI memory

## Current Questions
- Question:
- Table:
- Status:

## Migration Notes
- Migration:
- Reason:
- Risk:

## Links
- [[Backend Architecture]]
- [[Payments Architecture]]
- [[Admin Dashboard]]
- [[Duotalki HQ]]
'@

$adminDashboard = @'
# Admin Dashboard

## Areas
- Platform controls
- Payments
- Risk
- Support
- AI controls
- Content controls

## Current Work
- Item:
- Goal:
- Owner:

## Admin Risks
- Risk:
- Severity:
- Action:

## Links
- [[Payments Architecture]]
- [[Bug Tracker]]
- [[Release Log]]
- [[Duotalki HQ]]
'@

$launchPlan = @'
# Launch Plan

## Launch Goal
- Goal:
- Audience:
- Date target:

## Prelaunch
- Task:
- Owner:
- Status:

## Launch Week
- Task:
- Owner:
- Status:

## Post Launch
- Metric:
- Review date:
- Notes:

## Links
- [[Product Roadmap]]
- [[Release Log]]
- [[Duotalki HQ]]
'@

$releaseLog = @'
# Release Log

## Latest Release
- Date:
- Summary:
- Risk level:

## Shipped
- Item:
- Impact:
- Notes:

## Fixes
- Bug:
- Resolution:
- Notes:

## Follow Up
- Item:
- Owner:
- Status:

## Template
- [[Release Log Template]]
'@

$bugTemplate = @'
# Bug Template

## Title
-

## Summary
-

## Environment
- Page:
- Device:
- Browser:
- User role:

## Steps to Reproduce
1.
2.
3.

## Expected
-

## Actual
-

## Severity
- Critical / High / Medium / Low

## Owner
-

## Links
- [[Bug Tracker]]
- [[Release Log]]
'@

$featureTemplate = @'
# Feature Template

## Feature
-

## Problem
-

## Goal
-

## User Story
-

## Scope
- In:
- Out:

## Risks
-

## Dependencies
-

## Owner
-

## Links
- [[Feature Ideas]]
- [[Product Roadmap]]
'@

$claudePromptTemplate = @'
# Claude Prompt Template

## Goal
-

## Context
-

## Constraints
-

## Inputs
-

## Output Format
-

## Notes
-

## Links
- [[Prompt Vault]]
- [[Duotalki HQ]]
'@

$releaseLogTemplate = @'
# Release Log Template

## Release
- Date:
- Name:

## Summary
-

## Shipped
- Item:
- Item:

## Fixes
- Fix:
- Fix:

## Risks
-

## Follow Up
-

## Links
- [[Release Log]]
- [[Bug Tracker]]
'@

# File map.
$files = @{
    "00-Dashboard/Duotalki HQ.md" = $duotalkiHQ
    "01-Roadmap/Product Roadmap.md" = $productRoadmap
    "02-Bugs/Bug Tracker.md" = $bugTracker
    "03-Features/Feature Ideas.md" = $featureIdeas
    "04-Claude-Prompts/Prompt Vault.md" = $promptVault
    "05-AI-Systems/AI Teacher Matching.md" = $aiTeacherMatching
    "06-Payments/Payments Architecture.md" = $paymentsArchitecture
    "07-Frontend/UI UX Notes.md" = $uiUxNotes
    "08-Backend/Backend Architecture.md" = $backendArchitecture
    "09-Classroom/Duotalki Classroom.md" = $duotalkiClassroom
    "10-Database/Database Notes.md" = $databaseNotes
    "11-Admin/Admin Dashboard.md" = $adminDashboard
    "12-Marketing/Launch Plan.md" = $launchPlan
    "13-Release-Logs/Release Log.md" = $releaseLog
    "99-Templates/Bug Template.md" = $bugTemplate
    "99-Templates/Feature Template.md" = $featureTemplate
    "99-Templates/Claude Prompt Template.md" = $claudePromptTemplate
    "99-Templates/Release Log Template.md" = $releaseLogTemplate
}

foreach ($relativePath in $files.Keys) {
    $fullPath = Join-Path $VaultRoot $relativePath
    Ensure-File -Path $fullPath -Content $files[$relativePath]
}

Write-Host "Duotalki Obsidian vault structure is ready."










