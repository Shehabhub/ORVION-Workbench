# Actual transport/reporter callers on toy Git roots with counted STUB native boundaries.
# These fixtures prove orchestration/refusal only. Synthetic receipts/hooks never prove native certification.
$ErrorActionPreference='Stop';$fail=0
. (Join-Path $PSScriptRoot 'Invoke-DraftSteps.ps1')
. (Join-Path $PSScriptRoot 'remove-owned.ps1')
function Assert-Stage([string]$Name,[bool]$Condition,[string]$Detail=''){if($Condition){"PASS $Name"}else{$script:fail++;"FAIL $Name";if($Detail){$Detail}}}
$tempRoot=Join-Path ([IO.Path]::GetTempPath()) ('orvion-stage-'+[guid]::NewGuid().ToString('N').Substring(0,6))
[void][IO.Directory]::CreateDirectory($tempRoot)
# Native repository-consistency logs: RECOVER-1 alone (lawful in a sandbox for an undeployed target), and RECOVER-1 whose
# sub-count equals the total while STALE-1 is a second issue (SPEC-323 r2 and SPEC-327 were approved over such a log).
$ledger="  Primary ledger evidence is ABSENT, STALE or DISAGREES -- see above."
$cleanLog=Join-Path $tempRoot 'consistency-clean.log';[IO.File]::WriteAllText($cleanLog,"RECOVER-1: FAILED (2 issue(s))`r`n$ledger`r`nREPOSITORY CONSISTENCY: 1 issue(s) found`r`n")
$staleLine='STALE FRESHNESS METADATA: plan.md declares 2026-11-21 but line 9 carries 2026-11-22'
$staleLog=Join-Path $tempRoot 'consistency-stale.log';[IO.File]::WriteAllText($staleLog,"RECOVER-1: FAILED (2 issue(s))`r`n$ledger`r`n$staleLine`r`nREPOSITORY CONSISTENCY: 2 issue(s) found`r`n")
$savedGitGlobal=$env:GIT_CONFIG_GLOBAL;$savedGitNoSystem=$env:GIT_CONFIG_NOSYSTEM
$env:GIT_CONFIG_GLOBAL=Join-Path $tempRoot 'fixture.gitconfig';$env:GIT_CONFIG_NOSYSTEM='1'
$savedTrailer=$env:ORVION_COMMIT_TRAILER;$env:ORVION_COMMIT_TRAILER=$null
function Read-StageGit([string]$dir,[string[]]$arguments){$o=@(& git -C $dir @arguments 2>$null);if($LASTEXITCODE){throw 'STAGE_FIXTURE_GIT_FAILED'};$o}
function New-StageFixture([string]$Name,[switch]$Outside,[switch]$RefuseBoot,[string]$Clause='',[string]$BootScript='',[switch]$Delete){
    $dir=Join-Path $tempRoot $Name;[void][IO.Directory]::CreateDirectory($dir)
    $null=Read-StageGit $dir @('init','--quiet')
    foreach($pair in @(@('user.name','Stage Fixture'),@('user.email','fixture@invalid.local'),@('core.autocrlf','true'))){$null=Read-StageGit $dir @('config','--local',$pair[0],$pair[1])}
    foreach($part in 'scripts','changes','.githooks'){[void][IO.Directory]::CreateDirectory((Join-Path $dir $part))}
    [IO.File]::WriteAllText((Join-Path $dir 'a.txt'),"baseline`n")
    [IO.File]::WriteAllText((Join-Path $dir '.gitignore'),"# kept $([char]0x2014) UTF-8`n.orvion-local-certification.json`n")
    [IO.File]::WriteAllText((Join-Path $dir '.githooks/pre-commit'),"#!/bin/sh`nprintf '%s\n' hook >> .git/hook.calls`nif [ -f .git/hook-fail ] && [ `$(cat .git/hook-fail) -gt 0 ]; then echo `$((`$(cat .git/hook-fail)-1)) > .git/hook-fail; printf '%s\n' 'ORVION: BLOCKED' `"`$(cat .git/hook-code)`" 'SUBJECT: origin'; exit 1; fi`nexit 0`n")
    $native=@'
param([switch]$Boot,[switch]$Gate,[string]$Root,[string]$BaseRef,[string]$HeadRef)
# The character class of the real gates, which the Draft generator reads: $script:ProhibitedCharacter='[\x00-\x08\x0B\x0C\x0E-\x1F]'
Add-Content (Join-Path $Root '.git/native.calls') $(if($Boot){'boot'}else{'gate'})
__RESULT__
'@
    $answer=if($BootScript){$BootScript}elseif($RefuseBoot){"'ORVION: BLOCKED';exit 1"}else{"'ORVION: READY';'MODE: EXECUTE';'CR: SPEC-1';'STATUS: Approved';exit 0"}
    [IO.File]::WriteAllText((Join-Path $dir 'scripts/check_agent_continuity.ps1'),$native.Replace('__RESULT__',$answer))
    [IO.File]::WriteAllText((Join-Path $dir 'scripts/generate-ai-map.ps1'),"param([switch]`$Check)`nexit 0`n")
    $null=Read-StageGit $dir @('add','--','a.txt','.gitignore','.githooks/pre-commit','scripts')
    $null=Read-StageGit $dir @('commit','--quiet','-m','toy baseline; native commands are stubs')
    $main=@(Read-StageGit $dir @('rev-parse','HEAD'))[0]
    $Clause=$Clause.Replace('__BASE__',$main)
    $null=Read-StageGit $dir @('config','--local','core.hooksPath','.githooks')
    $wanted=Join-Path $dir 'new.txt';[IO.File]::WriteAllText($wanted,"stage-created-marker`n")
    $step=Get-DraftFileStep $dir 'new.txt' 'stage-created-marker' 'a counted disposable creation fixture'
    [IO.File]::Delete($wanted)
    if($Delete){$step=[pscustomobject]@{Text='Delete `a.txt`, whose baseline Git blob is '+@(Read-StageGit $dir @('rev-parse','HEAD:a.txt'))[0]+'.';Blob='0'*40};$Clause="has .gitignore `"kept $([char]0x2014) UTF-8`""}
    $target=if($Outside-or$Delete){'a.txt'}else{'new.txt'}
    $kept=if($Delete){'new.txt'}else{'a.txt'}
    if(!$Clause){$Clause='blob new.txt '+$step.Blob}
    $body=@"
# SPEC-1 toy transport fixture

## Status

[ ] Draft
[x] Approved
[ ] In Progress
[ ] Complete
[ ] Cancelled

## Write Scope

- ``$target``

## Out of Scope

- ``$kept``

## Implementation Steps

1. $($step.Text)

## Acceptance Criteria

- [ ] Fixture machine observation; ``check: $Clause``

## Runtime Checkpoint

Resume Step: 1
Blocker: None
Recovery Attempt: 0

## Execution Log

None.

## Verification Notes

None.

## Review Gate

- [ ] These counted stub callers do not establish native certification.
"@+"`n"
    $draft=Join-Path $tempRoot "$Name-draft.md";[IO.File]::WriteAllText($draft,$body)
    [IO.File]::Copy($draft,(Join-Path $dir 'changes/SPEC-1-probe.md'))
    $null=Read-StageGit $dir @('add','--','changes/SPEC-1-probe.md');$null=Read-StageGit $dir @('commit','--quiet','-m','toy Approved input under counted hook')
    $blob=@(Read-StageGit $dir @('rev-parse','HEAD:changes/SPEC-1-probe.md'))[0]
    $cfg=Join-Path $tempRoot "$Name.psd1"
    [IO.File]::WriteAllText($cfg,"@{Root='$dir';Main='$main';Id='SPEC-1';Slug='probe';Draft='$draft';Sha='$((Get-FileHash $draft).Hash)';Blob='$blob';User='Stage Fixture';Suffix='toy only';ApprovalNote='synthetic fixture only'}")
    [pscustomobject]@{Root=$dir;Config=$cfg;Draft=$draft;Main=$main;Head=@(Read-StageGit $dir @('rev-parse','HEAD'))[0];Blob=$step.Blob}
}
function New-ApprovalFixture([string]$Name,[string]$ApprovalEvidence){
    $createdFixture=New-StageFixture $Name
    $rel='changes/SPEC-1-probe.md'
    $null=Read-StageGit $createdFixture.Root @('rm','--quiet','--',$rel)
    # Real native repositories retain changes/TEMPLATE.md; git rm removed our toy's only file.
    [void][IO.Directory]::CreateDirectory((Join-Path $createdFixture.Root 'changes'))
    [void][IO.Directory]::CreateDirectory((Join-Path $createdFixture.Root '_ORVION_CANONICAL'))
    [IO.File]::WriteAllText((Join-Path $createdFixture.Root '_ORVION_CANONICAL/manifest.md'),"Active Change Request: None.`nLast Completed: **toy baseline**`n")
    $hook=Join-Path $createdFixture.Root '.githooks/pre-commit'
    [IO.File]::AppendAllText($hook,"`n")
    [IO.File]::WriteAllText($hook,"#!/bin/sh`nprintf '%s\n' hook >> .git/hook.calls`nprintf '%s\n' 'ORVION: READY' 'APPROVAL_EVIDENCE: $ApprovalEvidence'`nexit 0`n")
    $native=Join-Path $createdFixture.Root 'scripts/check_agent_continuity.ps1'
    [IO.File]::WriteAllText($native,"param([switch]`$Boot,[switch]`$Gate,[string]`$Root)`n'ORVION: READY';'MODE: PLAN';'ACTIVE_CR: none';exit 0`n")
    $null=Read-StageGit $createdFixture.Root @('add','--','.githooks/pre-commit','scripts/check_agent_continuity.ps1','_ORVION_CANONICAL/manifest.md')
    $null=Read-StageGit $createdFixture.Root @('commit','--quiet','-m','toy approval boundary; not native certification')
    $main=@(Read-StageGit $createdFixture.Root @('rev-parse','HEAD'))[0]
    $null=Read-StageGit $createdFixture.Root @('remote','add','origin',$createdFixture.Root)
    $null=Read-StageGit $createdFixture.Root @('update-ref','refs/remotes/origin/main',$main)
    $draftText=[IO.File]::ReadAllText($createdFixture.Draft).Replace('[ ] Draft','[x] Draft').Replace('[x] Approved','[ ] Approved')
    $draftText=$draftText.Replace('- `new.txt`','- `new.txt`'+"`n"+'- `_ORVION_CANONICAL/manifest.md`')
    [IO.File]::WriteAllText($createdFixture.Draft,$draftText)
    $blob=@(Read-StageGit $createdFixture.Root @('hash-object',"--path=$rel",'--',$createdFixture.Draft))[0]
    [IO.File]::WriteAllText($createdFixture.Config,"@{Root='$($createdFixture.Root)';Main='$main';Id='SPEC-1';Slug='probe';Draft='$($createdFixture.Draft)';Sha='$((Get-FileHash -LiteralPath $createdFixture.Draft).Hash)';Blob='$blob';User='Stage Fixture';Suffix='toy only';ApprovalNote='synthetic only';SandboxConsistency='$cleanLog'}")
    $createdFixture
}
# An approval fixture whose baseline is an earlier CR's allocate/approve/cancel commits above origin/main (CRM SPEC-304
# under SPEC-305, 2026-11-11). -Status is that CR's state at the top; -Extra adds a.txt to the top commit; -Name drops
# or keeps the Supersedes line; -Bound writes the top's bound record; -Floor puts an unbound other commit below them;
# -Scoped gives the CR a Write Scope naming w.txt and an implement commit writing it (WS-048).
function New-PendingFixture([string]$Name,[string]$Status='Cancelled',[switch]$Extra,[switch]$Unnamed,[switch]$Bound,[switch]$Floor,[switch]$Scoped){
    $f=New-ApprovalFixture $Name 'PASS';$root=$f.Root;$old='changes/SPEC-0-old.md'
    if($Floor){[IO.File]::WriteAllText((Join-Path $root 'b.txt'),"floor
");$null=Read-StageGit $root @('add','--','b.txt');$null=Read-StageGit $root @('commit','--quiet','-m','other: unbound floor')}
    [IO.File]::AppendAllText((Join-Path $root '.git/info/exclude'),".orvion-certifications/`n")
    $text="# SPEC-0 old`n`n## Status`n`n[x] Draft`n[ ] Approved`n[ ] Cancelled`n"
    if($Scoped){$text+="`n## Write Scope`n`n- ``$old```n- ``w.txt```n"}
    [IO.File]::WriteAllText((Join-Path $root $old),$text);$null=Read-StageGit $root @('add','--',$old);$null=Read-StageGit $root @('commit','--quiet','-m','SPEC-0: allocate')
    $text=$text.Replace('[x] Draft','[ ] Draft').Replace('[ ] Approved','[x] Approved');[IO.File]::WriteAllText((Join-Path $root $old),$text)
    [IO.File]::AppendAllText((Join-Path $root '_ORVION_CANONICAL/manifest.md'),"Approved: SPEC-0`n")
    $null=Read-StageGit $root @('add','--',$old,'_ORVION_CANONICAL/manifest.md');$null=Read-StageGit $root @('commit','--quiet','-m','SPEC-0: Approve')
    if($Scoped){[IO.File]::WriteAllText((Join-Path $root 'w.txt'),"in scope`n");$text+="Implemented.`n";[IO.File]::WriteAllText((Join-Path $root $old),$text);$null=Read-StageGit $root @('add','--',$old,'w.txt');$null=Read-StageGit $root @('commit','--quiet','-m','SPEC-0: implement')}
    if($Status-eq'Cancelled'){$text=$text.Replace('[x] Approved','[ ] Approved').Replace('[ ] Cancelled','[x] Cancelled')}else{$text+="Note.`n"}
    [IO.File]::WriteAllText((Join-Path $root $old),$text);$add=@($old)
    if($Extra){[IO.File]::WriteAllText((Join-Path $root 'a.txt'),"smuggled`n");$add+='a.txt'}
    $null=Read-StageGit $root (@('add','--')+$add);$null=Read-StageGit $root @('commit','--quiet','-m',"SPEC-0: $Status")
    $top=@(Read-StageGit $root @('rev-parse','HEAD'))[0]
    if($Bound){[void][IO.Directory]::CreateDirectory((Join-Path $root '.orvion-certifications'));[IO.File]::WriteAllText((Join-Path $root ".orvion-certifications/$top.json"),'{}')}
    $sup=if($Unnamed){"- ``changes/SPEC-9-other.md`` (Cancelled)"}else{"- ``$old`` (Cancelled; this contract carries it)"}
    [IO.File]::WriteAllText($f.Draft,[IO.File]::ReadAllText($f.Draft).Replace("## Write Scope","## Supersedes / Depends On`n`n$sup`n`n## Write Scope"))
    $blob=@(Read-StageGit $root @('hash-object','--path=changes/SPEC-1-probe.md','--',$f.Draft))[0]
    [IO.File]::WriteAllText($f.Config,"@{Root='$root';Main='$top';Id='SPEC-1';Slug='probe';Draft='$($f.Draft)';Sha='$((Get-FileHash -LiteralPath $f.Draft).Hash)';Blob='$blob';User='Stage Fixture';Suffix='toy only';ApprovalNote='synthetic only';SandboxConsistency='$cleanLog'}")
    $f.Head=$top;$f
}
$retryNative="`$c=@(Get-Content (Join-Path `$Root '.git/native.calls')).Count;if(`$c-le__N__){'ORVION: BLOCKED';'CODE: __CODE__';'SUBJECT: origin';exit 1};'ORVION: READY';'MODE: EXECUTE';'CR: SPEC-1';'STATUS: Approved';exit 0"
function Get-BootCalls($Fixture){@(Get-Content (Join-Path $Fixture.Root '.git/native.calls')|Where-Object{$_-eq'boot'}).Count}
function Invoke-StageFixture($Fixture,[string]$Tool='Invoke-ContractStage.ps1',[string]$Library=$PSScriptRoot,[string]$Stage='implement',[string]$Entry=''){
    $arguments=@('-NoProfile','-File',(Join-Path $Library $Tool),'-Config',$Fixture.Config)
    if($Tool-eq'Invoke-ContractStage.ps1'){$arguments+=@('-Stage',$Stage);if($Entry){$arguments+=@('-EntryFile',$Entry)}}
    $output=@(& pwsh @arguments 2>&1)-join"`n";$exit=$LASTEXITCODE
    [pscustomobject]@{Exit=$exit;Output=$output;FileExists=(Test-Path (Join-Path $Fixture.Root 'new.txt'));Head=@(Read-StageGit $Fixture.Root @('rev-parse','HEAD'))[0]}
}
function Set-StubReceipt($Fixture){
    @{cr='SPEC-1';result='READY';finishHead=@(Read-StageGit $Fixture.Root @('rev-parse','HEAD'))[0]}|ConvertTo-Json|Set-Content -LiteralPath (Join-Path $Fixture.Root '.orvion-local-certification.json')
}
try{
    $positive=New-StageFixture positive;$ok=Invoke-StageFixture $positive
    Assert-Stage 'actual create caller commits exact blob under normal counted hook; no missing HEAD-object assumption' ($ok.Exit-eq0-and$ok.FileExists-and@(Read-StageGit $positive.Root @('rev-parse','HEAD:new.txt'))[0]-ceq$positive.Blob-and@(Get-Content (Join-Path $positive.Root '.git/hook.calls')).Count-eq2)
    $messages=@(Read-StageGit $positive.Root @('log','--format=%B',"$($positive.Main)..HEAD",'--'))-join"`n"
    Assert-Stage 'no invented model/coauthor attribution enters actual commits' ($messages-notmatch'Claude|Anthropic|Co-Authored-By')
    Assert-Stage 'implement entry has no hold sentence without HoldNote' (!([IO.File]::ReadAllText((Join-Path $positive.Root 'changes/SPEC-1-probe.md')).Contains('ON HOLD')))
    Set-StubReceipt $positive;$review=Invoke-StageFixture $positive 'Test-ContractReview.ps1'
    Assert-Stage 'valid measured diagnostics pass, own CR metadata is implicitly scoped, native Gate is called once' ($review.Exit-eq0-and$review.Output-match'failures=0 unproven=0'-and@(Get-Content (Join-Path $positive.Root '.git/native.calls')|Where-Object{$_-eq'gate'}).Count-eq1)
    foreach($evidence in 'PASS','NOT APPLICABLE'){
        $approval=New-ApprovalFixture ('approval-'+$evidence.Replace(' ','-')) $evidence
        # HoldNote is optional: the PASS fixture has none and its entry ends at the transition sentence.
        if($evidence-eq'NOT APPLICABLE'){[IO.File]::WriteAllText($approval.Config,[IO.File]::ReadAllText($approval.Config).Replace("ApprovalNote='synthetic only';","ApprovalNote='synthetic only';HoldNote='Toy hold stays.';"))}
        $approved=Invoke-StageFixture $approval -Stage approve
        $approvedText=[IO.File]::ReadAllText((Join-Path $approval.Root 'changes/SPEC-1-probe.md'))
        Assert-Stage "actual approval caller respects native applicability $evidence" ($approved.Exit-eq0-and$approvedText.Contains('[x] Approved')) $approved.Output
        $held=$approvedText.Contains('before this transition. Toy hold stays.')
        Assert-Stage "approval entry carries the configured HoldNote only ($evidence)" ($approvedText.Contains('before this transition.')-and$held-eq($evidence-eq'NOT APPLICABLE')-and!$approvedText.Contains('ON HOLD'))
    }
    function Set-ConsistencyKey($Fixture,[string]$Value){[IO.File]::WriteAllText($Fixture.Config,[IO.File]::ReadAllText($Fixture.Config).Replace("SandboxConsistency='$cleanLog'",$Value));$Fixture.Head=@(Read-StageGit $Fixture.Root @('rev-parse','HEAD'))[0]}
    $staleFixture=New-ApprovalFixture 'approval-stale' 'PASS';Set-ConsistencyKey $staleFixture "SandboxConsistency='$staleLog'";$blocked=Invoke-StageFixture $staleFixture -Stage approve
    Assert-Stage 'a sandbox consistency issue beyond RECOVER-1 refuses approval before allocation' ($blocked.Exit-ne0-and$blocked.Output-match'SANDBOX_CONSISTENCY_NOT_CLEAN extra=1'-and$blocked.Head-ceq$staleFixture.Head-and!(Test-Path (Join-Path $staleFixture.Root 'changes/SPEC-1-probe.md'))) $blocked.Output
    $noLog=New-ApprovalFixture 'approval-nolog' 'PASS';Set-ConsistencyKey $noLog '';$blocked=Invoke-StageFixture $noLog -Stage approve
    Assert-Stage 'approval without a sandbox consistency log refuses before allocation' ($blocked.Exit-ne0-and$blocked.Output-match'SANDBOX_CONSISTENCY_LOG_REQUIRED'-and$blocked.Head-ceq$noLog.Head) $blocked.Output
    $named=New-ApprovalFixture 'approval-named' 'PASS';Set-ConsistencyKey $named "SandboxConsistency='$staleLog';ConsistencyAccepted=@('$staleLine')";$accepted=Invoke-StageFixture $named -Stage approve
    Assert-Stage 'an issue line the Draft names verbatim is accepted' ($accepted.Exit-eq0-and$accepted.Output-match'1 named line') $accepted.Output
    $absent=New-ApprovalFixture 'approval-absent-line' 'PASS';Set-ConsistencyKey $absent "SandboxConsistency='$staleLog';ConsistencyAccepted=@('STALE FRESHNESS METADATA: other.md')";$blocked=Invoke-StageFixture $absent -Stage approve
    Assert-Stage 'a named line absent from the log refuses' ($blocked.Exit-ne0-and$blocked.Output-match'CONSISTENCY_ACCEPTED_LINE_ABSENT'-and$blocked.Head-ceq$absent.Head) $blocked.Output
    $pinned=New-ApprovalFixture 'approval-pinned' 'PASS'
    [IO.File]::WriteAllText($pinned.Draft,[IO.File]::ReadAllText($pinned.Draft).Replace("check: blob new.txt $($pinned.Blob)","check: blob ai-map.json $($pinned.Blob)"))
    $oldConfig=Import-PowerShellDataFile $pinned.Config;$pinnedBlob=@(Read-StageGit $pinned.Root @('hash-object','--path=changes/SPEC-1-probe.md','--',$pinned.Draft))[0]
    [IO.File]::WriteAllText($pinned.Config,[IO.File]::ReadAllText($pinned.Config).Replace($oldConfig.Sha,(Get-FileHash -LiteralPath $pinned.Draft).Hash).Replace($oldConfig.Blob,$pinnedBlob))
    $pinned.Head=@(Read-StageGit $pinned.Root @('rev-parse','HEAD'))[0];$blocked=Invoke-StageFixture $pinned -Stage approve
    Assert-Stage 'approval refuses a criterion that Complete itself breaks, before allocation (SPEC-357)' ($blocked.Exit-ne0-and$blocked.Output-match'CRITERION_NEVER_HOLDS_AT_COMPLETE'-and$blocked.Head-ceq$pinned.Head-and!(Test-Path (Join-Path $pinned.Root 'changes/SPEC-1-probe.md'))) $blocked.Output
    $missing=New-ApprovalFixture 'approval-missing' 'UNREADABLE';$blocked=Invoke-StageFixture $missing -Stage approve
    Assert-Stage 'unreadable native approval evidence is not treated as approval success' ($blocked.Exit-ne0-and$blocked.Output-match'NATIVE_APPROVAL_EVIDENCE_UNREADABLE') $blocked.Output
    $reviewEntry=Join-Path $tempRoot 'review-entry.txt';[IO.File]::WriteAllText($reviewEntry,'Verdict: Confirmed Complete; counted stub fixture only')
    $ordered=Join-Path $positive.Root 'changes/SPEC-1-probe.md'
    $body=[IO.File]::ReadAllText($ordered);$gate=[regex]::Match($body,'(?ms)^## Review Gate\r?\n.*\z').Value
    $body=$body.Replace($gate,'').Replace('## Execution Log',$gate.TrimEnd()+"`n`n## Execution Log")
    [IO.File]::WriteAllText($ordered,$body);$null=Read-StageGit $positive.Root @('add','--','changes/SPEC-1-probe.md');$null=Read-StageGit $positive.Root @('commit','--quiet','-m','toy alternate legal section order');Set-StubReceipt $positive
    $reviewed=Invoke-StageFixture $positive -Stage review -Entry $reviewEntry
    $notes=[regex]::Match([IO.File]::ReadAllText($ordered),'(?ms)^## Verification Notes\r?\n(.*?)(?=^## |\z)').Groups[1].Value
    Assert-Stage 'review entry belongs to Verification Notes regardless of legal section order' ($reviewed.Exit-eq0-and$notes.Contains('Verdict: Confirmed Complete'))
    $outsideFixture=New-StageFixture outside -Outside;$blocked=Invoke-StageFixture $outsideFixture
    Assert-Stage 'whole Plan rejects an out-of-scope creation before its first write or commit' ($blocked.Exit-ne0-and$blocked.Output-match'DRAFT_PLAN_OUT_OF_SCOPE'-and!$blocked.FileExists-and$blocked.Head-ceq$outsideFixture.Head)
    $dirty=New-StageFixture dirty;[IO.File]::WriteAllText((Join-Path $dirty.Root 'unrelated.txt'),'preserve me');$blocked=Invoke-StageFixture $dirty
    Assert-Stage 'unrelated pre-existing dirt is preserved and never staged' ($blocked.Exit-ne0-and$blocked.Output-match'DIRTY_CHECKOUT'-and!$blocked.FileExists-and@(Read-StageGit $dirty.Root @('diff','--cached','--name-only')).Count-eq0-and[IO.File]::ReadAllText((Join-Path $dirty.Root 'unrelated.txt'))-ceq'preserve me')
    $stale=New-StageFixture stale;[IO.File]::AppendAllText($stale.Draft,'changed');$blocked=Invoke-StageFixture $stale
    Assert-Stage 'every stage rechecks exact selected Draft before native child or implementation' ($blocked.Exit-ne0-and$blocked.Output-match'DRAFT_SHA_MISMATCH'-and!$blocked.FileExists-and!(Test-Path (Join-Path $stale.Root '.git/native.calls')))
    $swapped=New-StageFixture swapped;[IO.File]::AppendAllText($swapped.Draft,"`nUnallocated external revision.`n")
    $swappedConfig=Import-PowerShellDataFile $swapped.Config
    $swappedBlob=@(Read-StageGit $swapped.Root @('hash-object','--path=changes/SPEC-1-probe.md','--',$swapped.Draft))[0]
    [IO.File]::WriteAllText($swapped.Config,"@{Root='$($swapped.Root)';Main='$($swappedConfig.Main)';Id='SPEC-1';Slug='probe';Draft='$($swapped.Draft)';Sha='$((Get-FileHash -LiteralPath $swapped.Draft).Hash)';Blob='$swappedBlob';User='Stage Fixture';Suffix='toy only';ApprovalNote='synthetic only';SandboxConsistency='$cleanLog'}")
    $blocked=Invoke-StageFixture $swapped
    Assert-Stage 'consistent replacement config cannot substitute an unallocated selected Draft before native child or writes' ($blocked.Exit-ne0-and$blocked.Output-match'SELECTED_DRAFT_NOT_ALLOCATED'-and!$blocked.FileExists-and$blocked.Head-ceq$swapped.Head-and!(Test-Path (Join-Path $swapped.Root '.git/native.calls')))
    $refusal=New-StageFixture refusal -RefuseBoot;$blocked=Invoke-StageFixture $refusal
    Assert-Stage 'native Boot refusal prevents the literal child and leaves target unchanged' ($blocked.Exit-ne0-and$blocked.Output-match'NATIVE_BOOT_REFUSED'-and!$blocked.FileExists-and$blocked.Head-ceq$refusal.Head)
    Assert-Stage 'native refusal retains its actual evidence for diagnosis' ($blocked.Output-match'ORVION: BLOCKED')
    $wrong=New-StageFixture wrong;$result=Invoke-StageFixture $wrong;if($result.Exit){throw 'STAGE_REVIEW_NEGATIVE_FIXTURE_NOT_VALID'}
    [IO.File]::WriteAllText((Join-Path $wrong.Root 'new.txt'),"wrong content`n");$null=Read-StageGit $wrong.Root @('add','--','new.txt');$null=Read-StageGit $wrong.Root @('commit','--quiet','-m','toy failed criterion');Set-StubReceipt $wrong
    $bad=Invoke-StageFixture $wrong 'Test-ContractReview.ps1'
    Assert-Stage 'printed failed criterion is a nonzero observation even when stub native Gate returns success' ($bad.Exit-eq1-and$bad.Output-match'criterion blob new.txt: FAILS')
    $wrongHead=@(Read-StageGit $wrong.Root @('rev-parse','HEAD'))[0];$blocked=Invoke-StageFixture $wrong -Stage review -Entry $reviewEntry
    Assert-Stage 'a Confirmed verdict never stands over a criterion that fails at HEAD' ($blocked.Exit-ne0-and$blocked.Output-match'CRITERION_FAILS_AT_REVIEW blob new.txt'-and$blocked.Head-ceq$wrongHead) $blocked.Output
    $deleted=New-StageFixture deleted -Delete;$done=Invoke-StageFixture $deleted
    Assert-Stage 'a Delete step commits the deletion and is logged as one, not as an edit with a null blob' ($done.Exit-eq0-and!@(Read-StageGit $deleted.Root @('ls-tree','--name-only','HEAD','--','a.txt')).Count-and[IO.File]::ReadAllText((Join-Path $deleted.Root 'changes/SPEC-1-probe.md')).Contains('`a.txt` deleted exactly as the step states, after its baseline blob was verified (0 insertions, 1 deletions)')) $done.Output
    Set-StubReceipt $deleted;$savedEncoding=[Console]::OutputEncoding
    try{[Console]::OutputEncoding=[Text.Encoding]::GetEncoding(437);$done=Invoke-StageFixture $deleted -Stage review -Entry $reviewEntry}finally{[Console]::OutputEncoding=$savedEncoding}
    Assert-Stage 'a criterion with non-ASCII text is judged by the UTF-8 bytes of the file under a CP437 console' ($done.Exit-eq0-and@(Read-StageGit $deleted.Root @('log','-1','--format=%s'))[0]-match'Review Confirmed Complete') $done.Output
    $forbidden=New-StageFixture forbidden;$result=Invoke-StageFixture $forbidden;if($result.Exit){throw 'STAGE_SCOPE_NEGATIVE_FIXTURE_NOT_VALID'}
    [IO.File]::WriteAllText((Join-Path $forbidden.Root 'a.txt'),"forbidden change`n");$null=Read-StageGit $forbidden.Root @('add','--','a.txt');$null=Read-StageGit $forbidden.Root @('commit','--quiet','-m','toy forbidden write');Set-StubReceipt $forbidden
    $bad=Invoke-StageFixture $forbidden 'Test-ContractReview.ps1'
    Assert-Stage 'forbidden range writes cannot become a success exit' ($bad.Exit-eq1-and$bad.Output-match'forbidden paths changed: \[a.txt\]')
    $unknown=New-StageFixture unknown -Clause 'same a.txt __BASE__';$result=Invoke-StageFixture $unknown;if($result.Exit){throw 'STAGE_UNKNOWN_FIXTURE_NOT_VALID'};Set-StubReceipt $unknown
    $bad=Invoke-StageFixture $unknown 'Test-ContractReview.ps1'
    Assert-Stage 'unsupported diagnostic checks stay explicit UNPROVEN, not a duplicate native engine or false pass' ($bad.Exit-eq2-and$bad.Output-match'UNPROVEN: native checks outside')
    $carried=New-PendingFixture 'pending-carried';$r1=Invoke-StageFixture $carried -Stage approve
    Assert-Stage 'a Cancelled CR named in Supersedes carries an unbound pending baseline to approval' ($r1.Exit-eq0-and$r1.Output-match'carries Cancelled changes/SPEC-0-old.md'-and[IO.File]::ReadAllText((Join-Path $carried.Root 'changes/SPEC-1-probe.md')).Contains('[x] Approved')) $r1.Output
    $scoped=New-PendingFixture 'pending-scoped' -Scoped;$rs=Invoke-StageFixture $scoped -Stage approve
    Assert-Stage 'a Cancelled CR whose own implement commit writes only its Write Scope carries the baseline (WS-048, SPEC-335)' ($rs.Exit-eq0-and$rs.Output-match'carries Cancelled changes/SPEC-0-old.md'-and[IO.File]::ReadAllText((Join-Path $scoped.Root 'changes/SPEC-1-probe.md')).Contains('[x] Approved')) $rs.Output
    $bound=New-PendingFixture 'pending-bound' -Status Approved -Bound;$r2=Invoke-StageFixture $bound -Stage approve
    Assert-Stage 'a bound pending baseline still approves (SPEC-284)' ($r2.Exit-eq0-and$r2.Output-match'bound record present') $r2.Output
    foreach($case in @(@('pending-unnamed',@{Unnamed=$true},'a Cancelled CR the Draft does not name'),@('pending-extra',@{Extra=$true},'a pending commit that also changes another file'),@('pending-approved',@{Status='Approved'},'a pending CR that is not Cancelled'),@('pending-floor',@{Floor=$true},'a Cancelled CR above an unbound commit that is not main'),@('pending-scoped-extra',@{Scoped=$true;Extra=$true},'a scoped Cancelled CR whose commit also changes a file outside its Write Scope'))){
        $p=$case[1];$fx=New-PendingFixture $case[0] @p;$rx=Invoke-StageFixture $fx -Stage approve
        Assert-Stage "refused before any write: $($case[2])" ($rx.Exit-ne0-and$rx.Output-match'PENDING_BASELINE_UNBOUND'-and$rx.Head-ceq$fx.Head-and!(Test-Path (Join-Path $fx.Root 'changes/SPEC-1-probe.md'))) $rx.Output
    }
    $once=New-StageFixture 'boot-once' -BootScript $retryNative.Replace('__N__','1').Replace('__CODE__','GIT_FETCH_FAILED');$r3=Invoke-StageFixture $once
    Assert-Stage 'one named transient Boot refusal gets exactly one retry, then the stage runs' ($r3.Exit-eq0-and$r3.FileExists-and(Get-BootCalls $once)-eq2) $r3.Output
    $twice=New-StageFixture 'boot-twice' -BootScript $retryNative.Replace('__N__','9').Replace('__CODE__','GIT_FETCH_FAILED');$r4=Invoke-StageFixture $twice
    Assert-Stage 'a second named refusal stands: no third Boot, no write' ($r4.Exit-ne0-and$r4.Output-match'NATIVE_BOOT_REFUSED'-and!$r4.FileExists-and(Get-BootCalls $twice)-eq2)
    $other=New-StageFixture 'boot-other' -BootScript $retryNative.Replace('__N__','9').Replace('__CODE__','DIRTY_CHECKOUT');$r5=Invoke-StageFixture $other
    Assert-Stage 'any other Boot refusal is not retried' ($r5.Exit-ne0-and(Get-BootCalls $other)-eq1)
    $nofetch=New-PendingFixture 'fetch-fails';$null=Read-StageGit $nofetch.Root @('remote','set-url','origin',(Join-Path $tempRoot 'no-such-origin'));$r6=Invoke-StageFixture $nofetch -Stage approve
    Assert-Stage 'a failed approve fetch is retried once and then stops before any write' ($r6.Exit-ne0-and$r6.Output-match'FETCH failed: one retry'-and$r6.Head-ceq$nofetch.Head) $r6.Output
    # BP-21: the repository's own commit hook refuses with a named transient code; the stage retries the commit once.
    function Set-RetryHook($Fixture,[int]$Fail,[string]$Code){[IO.File]::WriteAllText((Join-Path $Fixture.Root '.git/hook-fail'),"$Fail`n");[IO.File]::WriteAllText((Join-Path $Fixture.Root '.git/hook-code'),"CODE: $Code`n")}
    function Get-HookCalls($Fixture){@(Get-Content (Join-Path $Fixture.Root '.git/hook.calls')).Count-1}
    $c1=New-StageFixture 'commit-once';Set-RetryHook $c1 1 'GIT_FETCH_FAILED';$r7=Invoke-StageFixture $c1
    Assert-Stage 'one named transient commit-hook refusal gets exactly one retry, then the commit lands' ($r7.Exit-eq0-and$r7.Head-cne$c1.Head-and(Get-HookCalls $c1)-eq2-and@(Read-StageGit $c1.Root @('rev-parse','HEAD:new.txt'))[0]-ceq$c1.Blob) $r7.Output
    $c2=New-StageFixture 'commit-twice';Set-RetryHook $c2 9 'GIT_FETCH_FAILED';$r8=Invoke-StageFixture $c2
    Assert-Stage 'a second named commit refusal stands: no third attempt, HEAD unchanged' ($r8.Exit-ne0-and$r8.Output-match'COMMIT_REFUSED'-and$r8.Head-ceq$c2.Head-and(Get-HookCalls $c2)-eq2) $r8.Output
    $c3=New-StageFixture 'commit-other';Set-RetryHook $c3 9 'REPOSITORY_CONSISTENCY_FAILED';$r9=Invoke-StageFixture $c3
    Assert-Stage 'any other commit refusal is not retried' ($r9.Exit-ne0-and$r9.Head-ceq$c3.Head-and(Get-HookCalls $c3)-eq1) $r9.Output
    $mutantLib=Join-Path $tempRoot 'mutants';[void][IO.Directory]::CreateDirectory($mutantLib)
    foreach($file in 'Invoke-ContractStage.ps1','Test-ContractReview.ps1','lifecycle.ps1','Invoke-DraftSteps.ps1','apply-draft-steps.ps1'){[IO.File]::Copy((Join-Path $PSScriptRoot $file),(Join-Path $mutantLib $file))}
    $path=Join-Path $mutantLib 'Invoke-ContractStage.ps1';$body=[IO.File]::ReadAllText($path);$needle="if(`$file.File-notin`$scope){throw 'DRAFT_PLAN_OUT_OF_SCOPE'}";if(!$body.Contains($needle)){throw 'STAGE_SCOPE_MUTANT_ANCHOR'};[IO.File]::WriteAllText($path,$body.Replace($needle,''))
    $escaped=New-StageFixture escaped -Outside;$bad=Invoke-StageFixture $escaped -Library $mutantLib
    Assert-Stage 'causal removal mutant exposes first unscoped write, even though the later scope guard still refuses its commit' ($bad.Exit-ne0-and$bad.FileExists-and$bad.Head-ceq$escaped.Head)
    $path=Join-Path $mutantLib 'Test-ContractReview.ps1';$body=[IO.File]::ReadAllText($path);$needle='if(!$ok){$failed++}';if(!$body.Contains($needle)){throw 'STAGE_REVIEW_MUTANT_ANCHOR'};[IO.File]::WriteAllText($path,$body.Replace($needle,''))
    $bad=Invoke-StageFixture $wrong 'Test-ContractReview.ps1' $mutantLib
    Assert-Stage 'causal removal mutant returns false success for the exact failed-criterion observation' ($bad.Exit-eq0-and$bad.Output-match'criterion blob new.txt: FAILS')
    $path=Join-Path $mutantLib 'Invoke-ContractStage.ps1';$body=[IO.File]::ReadAllText((Join-Path $PSScriptRoot 'Invoke-ContractStage.ps1'))
    $needle="if(`$allocation.Count-ne1-or(Invoke-RepoGit @('rev-parse',`"`$(`$allocation[0]):`$ContractRel`"))-cne`$cfg.Blob){throw 'SELECTED_DRAFT_NOT_ALLOCATED'}"
    if(!$body.Contains($needle)){throw 'STAGE_ALLOCATION_MUTANT_ANCHOR'};[IO.File]::WriteAllText($path,$body.Replace($needle,''))
    $bad=Invoke-StageFixture $swapped -Library $mutantLib
    Assert-Stage 'causal removal of allocation binding allows the exact unallocated revision to execute' ($bad.Exit-eq0-and$bad.FileExists-and$bad.Head-cne$swapped.Head)
    $body=[IO.File]::ReadAllText((Join-Path $PSScriptRoot 'Invoke-ContractStage.ps1'));$needle='if($extra-gt0){throw "SANDBOX_CONSISTENCY_NOT_CLEAN extra=$extra"}'
    if(!$body.Contains($needle)){throw 'STAGE_CONSISTENCY_MUTANT_ANCHOR'};[IO.File]::WriteAllText($path,$body.Replace($needle,''))
    $mutantStale=New-ApprovalFixture 'approval-stale-mutant' 'PASS';Set-ConsistencyKey $mutantStale "SandboxConsistency='$staleLog'";$bad=Invoke-StageFixture $mutantStale -Library $mutantLib -Stage approve
    Assert-Stage 'causal removal of the consistency guard approves over a missed STALE-1 (the SPEC-327 repeat)' ($bad.Exit-eq0-and$bad.Head-cne$mutantStale.Head) $bad.Output
    $body=[IO.File]::ReadAllText((Join-Path $PSScriptRoot 'Invoke-ContractStage.ps1'));$needle='if(!$sup.Success-or!$sup.Groups[1].Value.Contains($x)){return $null}'
    if(!$body.Contains($needle)){throw 'STAGE_SUPERSEDES_MUTANT_ANCHOR'};[IO.File]::WriteAllText($path,$body.Replace($needle,''))
    $fx=New-PendingFixture 'mutant-unnamed' -Unnamed;$bad=Invoke-StageFixture $fx -Library $mutantLib -Stage approve
    Assert-Stage 'causal removal of the Supersedes check lets an unnamed Cancelled CR carry the baseline' ($bad.Exit-eq0) $bad.Output
    $body2=[IO.File]::ReadAllText((Join-Path $PSScriptRoot 'Invoke-ContractStage.ps1'));$needle2='if(@($other|Where-Object{$_-cnotin$scope}).Count){return $null}'
    if(!$body2.Contains($needle2)){throw 'STAGE_WRITE_SCOPE_MUTANT_ANCHOR'};[IO.File]::WriteAllText($path,$body2.Replace($needle2,''))
    $fx=New-PendingFixture 'mutant-scoped-extra' -Scoped -Extra;$bad=Invoke-StageFixture $fx -Library $mutantLib -Stage approve
    Assert-Stage 'causal removal of the Write Scope check lets a file outside it ride the carried baseline' ($bad.Exit-eq0) $bad.Output
    $needle="'(?m)^(SUBJECT: github:PUBLIC_READ:GIT_TIMEOUT|CODE: GIT_FETCH_FAILED)\r?`$'"
    if(!$body.Contains($needle)){throw 'STAGE_RETRY_MUTANT_ANCHOR'};[IO.File]::WriteAllText($path,$body.Replace($needle,"'(?m)^CODE: '"))
    $fx=New-StageFixture 'mutant-retry' -BootScript $retryNative.Replace('__N__','9').Replace('__CODE__','DIRTY_CHECKOUT');$null=Invoke-StageFixture $fx -Library $mutantLib
    Assert-Stage 'causal widening of the retry to any code retries an unnamed refusal' ((Get-BootCalls $fx)-eq2)
}finally{
    $env:GIT_CONFIG_GLOBAL=$savedGitGlobal;$env:GIT_CONFIG_NOSYSTEM=$savedGitNoSystem
    $env:ORVION_COMMIT_TRAILER=$savedTrailer
    $resolved=[IO.Path]::GetFullPath($tempRoot)
    $allowedTemp=[IO.Path]::GetFullPath([IO.Path]::GetTempPath()).TrimEnd('\')
    if((Split-Path $resolved -Parent)-cne$allowedTemp-or(Split-Path $resolved -Leaf)-notlike'orvion-stage-*'){throw 'STAGE_TEST_CLEANUP_BOUNDARY'}
    # Reuse the existing owned-tree helper: Windows Git objects may be read-only.
    $null=Remove-OrvionOwnedTree -Path $resolved -AllowedRoots @($allowedTemp)
}
if($fail){throw "NATIVE_STAGE_CALLERS_FAILED:$fail"};'NATIVE_STAGE_CALLERS PASS (stub boundaries only, not native certification)'
