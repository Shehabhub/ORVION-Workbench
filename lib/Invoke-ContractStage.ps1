# Generic executor for an owner-approved ORVION contract on its AUTHORITATIVE checkout (agent tooling, not
# repository code). Replaces the per-contract copies execute-crc.ps1 / execute-crb.ps1 (2026-10-19), one of
# which carried a recursing `Git` helper. Every mismatch throws before any write; every commit goes through
# the repository's own pre-commit hook. The implement stage applies the frozen Draft's own steps literally
# (apply-draft-steps.ps1) and verifies each blob, so nothing is copied from a sandbox. Every git read that a
# decision rests on goes through Invoke-RepoGit, which throws on a failed git: an unchecked `git status` that fails
# prints nothing, which read as a clean checkout (found by failure injection, 2026-10-19).
# Creation uses the existing applier's complete read-only Plan; this adapter never invents literal edits.
#
# Config (.psd1): Root, Main (full baseline SHA), Id, Slug, Draft (path), Sha (Draft SHA-256), Blob (Draft
# Git blob), User, Suffix (commit suffix), ApprovalNote (one sentence naming the owner's approval),
# Retired (optional paths the Draft deletes), Gh (owner/repo), GhUser (account for gh, optional), HoldNote (optional:
# a sentence the approve and implement entries end with; absent means none), SandboxConsistency (approve: the sandbox's
# native repository-consistency log on the Draft's final tree), ConsistencyAccepted (optional exact log lines the Draft names).
param([Parameter(Mandatory)][string]$Config,
      [Parameter(Mandatory)][ValidateSet('approve','implement','review','complete','bind')][string]$Stage,[string]$EntryFile)
$ErrorActionPreference='Stop'
. (Join-Path $PSScriptRoot 'lifecycle.ps1')
. (Join-Path $PSScriptRoot 'Invoke-DraftSteps.ps1')
$cfg=Import-PowerShellDataFile $Config
$holdNote=if($cfg.HoldNote){' '+$cfg.HoldNote}else{''}
$r=$cfg.Root;$Id=$cfg.Id;$ContractRel="changes/$Id-$($cfg.Slug).md";$Retired=@($cfg.Retired|Where-Object{$_})
$log=Join-Path (Split-Path $Config -Parent) "$Id-lifecycle.log"
function Write-Say([string]$s){$l="[$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')] $s";Add-Content -LiteralPath $log -Value $l -Encoding utf8;$l}
function Invoke-RepoGit([string[]]$GitArgs){$o=& git -C $r -c core.quotepath=false @GitArgs 2>$null;if($LASTEXITCODE){throw "git $($GitArgs-join' ') failed ($LASTEXITCODE)"};$o}
function Get-Brief([string]$t){(($t-split"`r?`n")|Where-Object{$_-match'^(ORVION|MODE|CODE|SUBJECT|APPROVAL_EVIDENCE|CRITERIA|BLOCKER|PREPARE):'}|Select-Object -First 8)-join' | '}
# The one named transient refusal class (Boot, fetch and the repository's own commit hook): one retry each (DEC-33 rule 8).
$transient='(?m)^(SUBJECT: github:PUBLIC_READ:GIT_TIMEOUT|CODE: GIT_FETCH_FAILED)\r?$'
function Save-Commit([string]$Message){
    Assert-StageScope
    $targets=@($allowedPaths|Where-Object{(Test-Path -LiteralPath (Get-DraftTargetPath $r $_))-or@(Invoke-RepoGit @('ls-files','--',$_)).Count})
    if(!$targets.Count){throw 'NO_SCOPED_COMMIT_TARGETS'}
    Invoke-RepoGit (@('add','-A','--')+$targets)|Out-Null
    Assert-StageScope
    # Git owns actual authorship. Only explicit operator text is retained; no invented model identity.
    $messageText=if($env:ORVION_COMMIT_TRAILER){"$Message`n`n$env:ORVION_COMMIT_TRAILER"}else{$Message}
    $before=Invoke-RepoGit @('rev-parse','HEAD')
    $out=& git -C $r commit -q -m $messageText 2>&1|Out-String;$code=$LASTEXITCODE
    # A hook refusal writes no commit: one retry of the named transient class, the index unchanged (BP-21).
    if($code-and$out-match$transient-and(Invoke-RepoGit @('rev-parse','HEAD'))-ceq$before){Add-Content -LiteralPath $log -Value $out -Encoding utf8;Write-Say "COMMIT $($Matches[1]): one retry";$out=& git -C $r commit -q -m $messageText 2>&1|Out-String;$code=$LASTEXITCODE}
    Add-Content -LiteralPath $log -Value $out -Encoding utf8
    if($code){Write-Say "COMMIT REFUSED ($code): $Message :: $(Get-Brief $out)";throw 'COMMIT_REFUSED'}
    Write-Say ("COMMIT OK {0} {1} :: {2}" -f (Invoke-RepoGit @('rev-parse','HEAD')),$Message,(Get-Brief $out));$out
}
function Set-Manifest([string]$Key,[string]$Value){
    $manifestRel='_ORVION_CANONICAL/manifest.md';$t=Read-RepoText $r $manifestRel
    $m=[regex]::Matches($t,"(?m)^$([regex]::Escape($Key)): [^\r\n]*");if($m.Count-ne1){throw "MANIFEST_LINE_COUNT:$Key"}
    Write-RepoText $r $manifestRel ($t.Remove($m[0].Index,$m[0].Length).Insert($m[0].Index,"${Key}: $Value"))
}
function Get-Entry{if(!$EntryFile-or!(Test-Path $EntryFile)){throw 'ENTRY_FILE_REQUIRED'};$e=[IO.File]::ReadAllText($EntryFile).Trim();$e-replace"`r?`n",(Get-Newline (Read-RepoText $r $ContractRel))}
function Add-StageEntry([string]$SectionText,[string]$Heading,[string]$Entry){
    # Legal native contracts need not put Review Gate after Verification Notes.
    $sections=[regex]::Matches($SectionText,('(?ms)^## '+[regex]::Escape($Heading)+'\r?\n.*?(?=^## |\z)'))
    if($sections.Count-ne1){throw 'NATIVE_ENTRY_SECTION_AMBIGUOUS'}
    $nl=Get-Newline $SectionText
    $SectionText.Insert($sections[0].Index+$sections[0].Length,$nl+$Entry+$nl+$nl)
}
# The native contract owns scope; the accepted applier owns literal grammar and whole-plan preflight.
function Get-DeclaredScope([string]$ScopeText){
    $section=[regex]::Match(($ScopeText-replace"`r`n","`n"),'(?s)## Write Scope\s+(.+?)\n## ')
    if(!$section.Success){throw 'WRITE_SCOPE_MISSING'}
    @($section.Groups[1].Value-split"`n"|Where-Object{$_-match'^- `'}|ForEach-Object{($_-replace'^- `([^`]+)`.*$','$1')-replace'\\','/'})
}
function Assert-StageScope{
    $changed=@(Invoke-RepoGit @('diff','--name-only','--no-renames','--'))+@(Invoke-RepoGit @('diff','--cached','--name-only','--no-renames','--'))+@(Invoke-RepoGit @('ls-files','--others','--exclude-standard'))
    if(@($changed|Where-Object{$_-notin$allowedPaths}).Count){throw 'OUT_OF_SCOPE_WRITE: refuses before staging unrelated paths'}
}
function Read-LiteralPlan{
    $json=& pwsh -NoProfile -File (Join-Path $PSScriptRoot 'apply-draft-steps.ps1') -Draft $cfg.Draft -Root $r -Plan 2>&1|Out-String
    if($LASTEXITCODE){throw 'DRAFT_PLAN_REFUSED'}
    $plan=$json|ConvertFrom-Json
    if($plan.Schema-ne1-or$plan.DraftSHA256-cne$cfg.Sha-or$plan.Root-cne[IO.Path]::GetFullPath($r)-or!@($plan.Files).Count){throw 'DRAFT_PLAN_IDENTITY_MISMATCH'}
    foreach($file in $plan.Files){$null=Get-DraftTargetPath $r $file.File;if($file.File-notin$scope){throw 'DRAFT_PLAN_OUT_OF_SCOPE'}}
    $plan
}
# The CR a pending top carries, or $null: walk first parents from $Head while each commit changes one change file X
# (the same X throughout) plus only the manifest, ai-map and paths in X's Write Scope, down to $Main or a bound record, at
# most 20 commits; X must read [x] Cancelled at $Head and appear in the Draft's Supersedes section (CRM
# CANCELLED_SEGMENT_NOT_CARRIED). WS-048: the Write Scope bullets mirror CRM OUT_OF_SCOPE_WRITE, which judges the same
# paths per commit at publication; CRM freezes Write Scope after approval, so reading it at $Head reads the frozen list.
function Get-CarriedCancel([string]$Head,[string]$Main){
    $x=$null;$c=$Head;$other=@()
    for($n=0;$c-ne$Main-and!(Test-Path -LiteralPath (Join-Path $r ".orvion-certifications\$c.json"));$n++){
        if($n-ge20){return $null}
        $files=@(Invoke-RepoGit @('diff-tree','--no-commit-id','--name-only','-r','--no-renames',$c))
        $own=@($files|Where-Object{$_-like'changes/*.md'})
        if($own.Count-ne1-or($x-and$own[0]-cne$x)){return $null}
        $x=$own[0];$other+=@($files|Where-Object{$_-cnotin@($x,'_ORVION_CANONICAL/manifest.md','ai-map.json')})
        $c=Invoke-RepoGit @('rev-parse',"$c^")
    }
    if(!$x){return $null}
    $text=(@(Invoke-RepoGit @('show',"${Head}:$x"))-join"`n")-replace"`r",''
    if($text-notmatch'(?m)^\[x\] Cancelled\s*$'){return $null}
    $ws=[regex]::Match($text,'(?s)\n## Write Scope\n(.*?)(?=\n## |\z)')
    $scope=@([regex]::Matches($ws.Groups[1].Value,'(?m)^-\s+(.+?)\s*$')|ForEach-Object{$_.Groups[1].Value.Trim('`')-replace'\\','/'})
    if(@($other|Where-Object{$_-cnotin$scope}).Count){return $null}
    $sup=[regex]::Match(([IO.File]::ReadAllText($cfg.Draft)-replace"`r`n","`n"),'(?s)\n## Supersedes / Depends On\n(.*?)(?=\n## |\z)')
    if(!$sup.Success-or!$sup.Groups[1].Value.Contains($x)){return $null}
    $x
}

if(!(Test-Path -LiteralPath $r -PathType Container)-or!([IO.Path]::IsPathFullyQualified($r))){throw 'ROOT_MISMATCH'}
if((Invoke-RepoGit @('rev-parse','--show-toplevel'))-ne($r-replace'\\','/')){throw 'ROOT_MISMATCH'}
if((Invoke-RepoGit @('config','user.name'))-ne$cfg.User){throw 'IDENTITY_MISMATCH'}
if(Invoke-RepoGit @('status','--porcelain')){throw 'DIRTY_CHECKOUT'}
if((Invoke-RepoGit @('config','--get','core.hooksPath'))-cne'.githooks'-or!(Test-Path -LiteralPath (Join-Path $r '.githooks/pre-commit') -PathType Leaf)){throw 'NORMAL_NATIVE_HOOK_REQUIRED'}
if($Id-notmatch'^SPEC-\d+$'-or$cfg.Slug-notmatch'^[a-z0-9][a-z0-9-]*$'-or$cfg.Main-cnotmatch'^[0-9a-f]{40}$'-or$cfg.Sha-cnotmatch'^[0-9A-F]{64}$'-or$cfg.Blob-cnotmatch'^[0-9a-f]{40}$'){throw 'CONFIG_IDENTITY_INVALID'}
if((Get-FileHash -LiteralPath $cfg.Draft -Algorithm SHA256).Hash-cne$cfg.Sha){throw 'DRAFT_SHA_MISMATCH'}
if((Invoke-RepoGit @('hash-object',"--path=$ContractRel",'--',$cfg.Draft))-cne$cfg.Blob){throw 'DRAFT_FILTERED_BLOB_MISMATCH'}
if($Stage-cne'approve'){
    $allocation=@(Invoke-RepoGit @('log','--diff-filter=A','--format=%H','--',$ContractRel))
    if($allocation.Count-ne1-or(Invoke-RepoGit @('rev-parse',"$($allocation[0]):$ContractRel"))-cne$cfg.Blob){throw 'SELECTED_DRAFT_NOT_ALLOCATED'}
}
$scope=Get-DeclaredScope ([IO.File]::ReadAllText($cfg.Draft));$allowedPaths=@($scope)+@($ContractRel)
foreach($path in $allowedPaths){$null=Get-DraftTargetPath $r $path}
foreach($path in $Retired){$null=Get-DraftTargetPath $r $path;if($path-notin$scope){throw 'RETIRED_OUT_OF_SCOPE'}}
$native=Join-Path $r 'scripts/check_agent_continuity.ps1'
if(!(Test-Path -LiteralPath $native -PathType Leaf)){throw 'NATIVE_BOOT_UNAVAILABLE'}
$boot=& pwsh -NoProfile -File $native -Root $r -Boot 2>&1|Out-String
$bootCode=$LASTEXITCODE
# The read-only Boot is retried once on the two named transient fetch refusals only (event native-boot-git-timeout-retry).
if($bootCode-and$boot-match$transient){Write-Say "NATIVE BOOT $($Matches[1]): one retry";$boot=& pwsh -NoProfile -File $native -Root $r -Boot 2>&1|Out-String;$bootCode=$LASTEXITCODE}
# Even refusal must preserve the native ACTION/WRITE/context and named blocker.
$boot
Write-Say ("NATIVE BOOT exit=$bootCode : "+(Get-Brief $boot))
if($bootCode-or$boot-notmatch'(?m)^ORVION: READY\r?$'){throw 'NATIVE_BOOT_REFUSED'}
if($Stage-in'implement','review','complete'){
    if($boot-notmatch("(?m)^CR: "+[regex]::Escape($Id)+"\r?$")-or$boot-notmatch'(?m)^MODE: (EXECUTE|VERIFY)\r?$'){throw 'NATIVE_BOOT_SUBJECT_NOT_ACTIVE'}
}
switch($Stage){
'approve'{
    Write-Say "=== $Id approve stage start; draft $($cfg.Draft)"
    $h=(Get-FileHash -Algorithm SHA256 $cfg.Draft).Hash;if($h-ne$cfg.Sha){throw "DRAFT_SHA_MISMATCH $h"}
    if((Invoke-RepoGit @('hash-object',"--path=$ContractRel",'--',$cfg.Draft))-ne$cfg.Blob){throw 'DRAFT_BLOB_MISMATCH'}
    # The sandbox's full native consistency run on the Draft's final tree: nothing beyond RECOVER-1 and the lines the
    # Draft names may fail (SPEC-323 r2 and SPEC-327 were approved over a missed STALE-1; event draft-pins-blob-of-file-later-step-edits).
    if(!$cfg.SandboxConsistency-or!(Test-Path -LiteralPath $cfg.SandboxConsistency -PathType Leaf)){throw 'SANDBOX_CONSISTENCY_LOG_REQUIRED'}
    $extra=Get-ConsistencyExtra $cfg.SandboxConsistency @($cfg.ConsistencyAccepted);if($extra-gt0){throw "SANDBOX_CONSISTENCY_NOT_CLEAN extra=$extra"}
    Write-Say "sandbox consistency: no issue beyond RECOVER-1 and $(@($cfg.ConsistencyAccepted|Where-Object{$_}).Count) named line(s); sha256 $((Get-FileHash -LiteralPath $cfg.SandboxConsistency).Hash)"
    # The fetch is read-only for the checkout: one retry on a failed exit (event native-boot-git-timeout-retry).
    try{Invoke-RepoGit @('fetch','-q','origin')|Out-Null}catch{Write-Say "FETCH failed: one retry ($_)";Invoke-RepoGit @('fetch','-q','origin')|Out-Null}
    $head=Invoke-RepoGit @('rev-parse','HEAD');$om=Invoke-RepoGit @('rev-parse','origin/main')
    if($head-ne$cfg.Main){throw "BASELINE_MOVED head=$head"}
    # SPEC-284 ordered pending candidates: a baseline not yet promoted is lawful only as a descendant of
    # main with its own bound record in this original checkout, or (SPEC-273 carriage) when its unbound top is
    # only one earlier CR's allocate/approve/cancel commits, that CR Cancelled and named in this Draft's Supersedes.
    if($om-ne$cfg.Main){
        & git -C $r merge-base --is-ancestor $om $head 2>$null;if($LASTEXITCODE){throw "BASELINE_NOT_DESCENDANT origin=$om"}
        if(Test-Path -LiteralPath (Join-Path $r ".orvion-certifications\$head.json")){Write-Say "baseline $head is a pending candidate above main $om, bound record present"}
        else{$carried=Get-CarriedCancel $head $om;if(!$carried){throw "PENDING_BASELINE_UNBOUND $head"}
            Write-Say "baseline $head carries Cancelled $carried (named in Supersedes) above $om or a bound record"}
    }
    if(Invoke-RepoGit @('status','--porcelain')){throw 'DIRTY_CHECKOUT'}
    if(Test-Path (Join-Path $r $ContractRel)){throw 'CONTRACT_EXISTS'}
    $text=[IO.File]::ReadAllText($cfg.Draft);$n=0
    $bad=Get-InfeasibleCriteria $text;if($bad.Count){throw "CRITERION_NEVER_HOLDS_AT_COMPLETE $($bad-join'; ')"}
    foreach($m in [regex]::Matches($text,'\| `([^`]+)` \| `([0-9a-f]{40})` \|')){$n++
        $a=Invoke-RepoGit @('rev-parse',"HEAD:$($m.Groups[1].Value)");if($a-ne$m.Groups[2].Value){throw "ANCHOR_MISMATCH $($m.Groups[1].Value) $a"}}
    Write-Say "preconditions: sha256 $h = approved; blob $($cfg.Blob); HEAD=$head; origin/main=$om; clean; $n source anchors match"
    Copy-Item -LiteralPath $cfg.Draft -Destination (Join-Path $r $ContractRel)
    Save-Commit "${Id}: allocate exact frozen Draft ($($cfg.Suffix))"|Out-Null
    $alloc=Invoke-RepoGit @('rev-parse','HEAD');if((Invoke-RepoGit @('rev-parse',"HEAD:$ContractRel"))-ne$cfg.Blob){throw 'ALLOCATED_BLOB_MISMATCH'}
    $t=Read-RepoText $r $ContractRel;$nl=Get-Newline $t;$t=Set-Status $t 'Draft' 'Approved'
    $t=Add-StageEntry $t 'Verification Notes' ("### $(Get-Date -Format yyyy-MM-dd) — Gate 1 approval recorded${nl}${nl}$($cfg.ApprovalNote) Immediately before allocation the hash, the Draft blob $($cfg.Blob), all $n source anchors, the baseline HEAD $($cfg.Main) against refreshed origin/main $om and a clean checkout were revalidated, and the pre-commit allocator admitted the identity; Draft allocated as $($alloc.Substring(0,7)). No implementation performed before this transition.$holdNote")
    Write-RepoText $r $ContractRel $t;Set-Manifest 'Active Change Request' "``$ContractRel``";Update-Projections $r
    $out=(Save-Commit "${Id}: Approve exact frozen contract ($($cfg.Suffix))")-join"`n"
    # The native engine derives applicability. A REPOSITORY-only scope legitimately reports NOT APPLICABLE.
    if($out-notmatch'(?m)^ORVION: READY\r?$'-or$out-notmatch'(?m)^APPROVAL_EVIDENCE: (PASS|NOT APPLICABLE)\r?$'){throw 'NATIVE_APPROVAL_EVIDENCE_UNREADABLE'}
}
'implement'{
    Write-Say "=== $Id implement stage start"
    $t=Read-RepoText $r $ContractRel;if($t-notmatch'(?m)^\[x\] Approved'){throw 'NOT_APPROVED'};if($t-match'(?m)^Resume Step: DONE'){throw 'ALREADY_DONE'}
    $plan=Read-LiteralPlan;$files=[ordered]@{}
    foreach($file in $plan.Files){if($file.Skip){throw "ALREADY_APPLIED $($file.File)"};$files[$file.File]=$file.Blob}
    foreach($f in $Retired){if(!(Test-Path -LiteralPath (Join-Path $r $f))){throw "RETIRED_ALREADY_ABSENT $f"}}
    $ap=& pwsh -NoProfile -File (Join-Path $PSScriptRoot 'apply-draft-steps.ps1') -Draft $cfg.Draft -Root $r 2>&1|Out-String
    Add-Content -LiteralPath $log -Value $ap -Encoding utf8;if($LASTEXITCODE){throw 'DRAFT_STEPS_DID_NOT_REPRODUCE'}
    if($Retired.Count){Invoke-RepoGit (@('rm','-q','--')+$Retired)|Out-Null}
    Update-Projections $r
    & pwsh -NoProfile -WorkingDirectory $r -File (Join-Path $r 'scripts/generate-ai-map.ps1') -Check *>$null;if($LASTEXITCODE){throw "GENERATOR_CHECK $LASTEXITCODE"}
    Assert-StageScope
    $num=@{};foreach($s in @(Invoke-RepoGit (@('diff','--numstat','--')+@($files.Keys)))){$p=$s-split"`t";$num[$p[2]]="$($p[0]) insertions, $($p[1]) deletions"}
    foreach($file in $plan.Files|Where-Object Create){$num[$file.File]="$(@([IO.File]::ReadAllLines((Join-Path $r $file.File))).Count) insertions, 0 deletions (created)"}
    $alloc=(Invoke-RepoGit @('log','--diff-filter=A','--format=%h','--',$ContractRel));$appr=(Invoke-RepoGit @('rev-parse','--short=7','HEAD'))
    $t=Read-RepoText $r $ContractRel;$nl=Get-Newline $t;$t=Set-Status $t 'Approved' 'In Progress'
    $lines=@("- Step 1 Applied: native recorded Gate 1 evidence names this exact Draft's SHA-256; the baseline HEAD was $($cfg.Main) and every source anchor matched there; Draft allocated as $alloc and approved as $appr with APPROVAL_EVIDENCE: PASS.")
    # A Delete step (apply-draft-steps WS-052) plans the null blob: logged as a deletion and proven absent from HEAD.
    $gone='0'*40
    $i=1;foreach($f in $files.Keys){$i++;$lines+=if($files[$f]-eq$gone){"- Step $i Applied: ``$f`` deleted exactly as the step states, after its baseline blob was verified ($($num[$f]))."}else{"- Step $i Applied: ``$f`` edited exactly as the step states; blob $($files[$f]) ($($num[$f]))."}}
    $lines+="- Step $($i+1) Applied: generator rerun, ``generate-ai-map.ps1 -Check`` exit 0, the staged change names only Write Scope paths. Every edit was applied literally from this contract's steps and its Git blob checked before commit. Fresh timed and watched Finish, independent Review, Complete and candidate binding remain.$holdNote"
    $e="### $(Get-Date -Format yyyy-MM-dd) — Implementation checkpoint (governed automation)${nl}${nl}Outcome: Complete (implementation steps; final verification pending)${nl}${nl}"+($lines-join$nl)
    $t=Add-StageEntry $t 'Execution Log' $e;$t=Set-Once $t "Resume Step: 1$nl" "Resume Step: DONE$nl" 'checkpoint';Write-RepoText $r $ContractRel $t
    Save-Commit "${Id}: implement the approved contract; Runtime Checkpoint DONE before timed Finish ($($cfg.Suffix))"|Out-Null
    foreach($f in $files.Keys){if($files[$f]-eq$gone){if(@(Invoke-RepoGit @('ls-tree','--name-only','HEAD','--',$f)).Count){throw "COMMITTED_DELETE_MISSING $f"};continue}
        if((Invoke-RepoGit @('rev-parse',"HEAD:$f"))-ne$files[$f]){throw "COMMITTED_BLOB_MISMATCH $f"}}
    Write-Say "implement stage end; $($files.Count) committed blobs verified"
}
'review'{
    if(Invoke-RepoGit @('status','--porcelain')){throw 'DIRTY_CHECKOUT'}
    $rc=Get-Content -Raw (Join-Path $r '.orvion-local-certification.json')|ConvertFrom-Json
    if($rc.cr-ne$Id-or$rc.result-ne'READY'-or$rc.finishHead-ne(Invoke-RepoGit @('rev-parse','HEAD'))){throw "RECEIPT_NOT_FRESH $($rc.cr) $($rc.result) $($rc.finishHead)"}
    $e=Get-Entry;if($e-notmatch'Verdict: Confirmed Complete'){throw 'NO_VERDICT'}
    # A verdict never stands over a criterion that fails now or can never hold at Complete (SPEC-357 Review c8f2502
    # confirmed over criterion 16). Keyed checks and the files Complete rewrites stay with the native Complete gate.
    $ct=Read-RepoText $r $ContractRel;$bad=Get-InfeasibleCriteria $ct;if($bad.Count){throw "CRITERION_NEVER_HOLDS_AT_COMPLETE $($bad-join'; ')"}
    $ac=[regex]::Match(($ct-replace"`r`n","`n"),'(?s)\n## Acceptance Criteria\n(.+?)\n## ').Groups[1].Value
    foreach($m in [regex]::Matches($ac,'`check: (blob|has|lacks) (\S+) (?:"([^"]+)"|([0-9a-f]{40}))`')){
        $k=$m.Groups[1].Value;$p=$m.Groups[2].Value;if($p.Contains('#')-or$p-in'_ORVION_CANONICAL/manifest.md','ai-map.json'){continue}
        $text=@(Invoke-DraftGitText @('-C',$r,'show',"HEAD:$p"))-join"`n";if($LASTEXITCODE){throw "CRITERION_UNREADABLE_AT_REVIEW $p"}
        $ok=switch($k){'blob'{(Invoke-RepoGit @('rev-parse',"HEAD:$p"))-ceq$m.Groups[4].Value}'has'{$text.Contains($m.Groups[3].Value)}'lacks'{-not$text.Contains($m.Groups[3].Value)}}
        if(!$ok){throw "CRITERION_FAILS_AT_REVIEW $k $p"}
    }
    $t=Read-RepoText $r $ContractRel;Write-RepoText $r $ContractRel (Add-StageEntry $t 'Verification Notes' $e)
    Save-Commit "${Id}: Review Confirmed Complete after fresh verification ($($cfg.Suffix))"|Out-Null
}
'complete'{
    if(Invoke-RepoGit @('status','--porcelain')){throw 'DIRTY_CHECKOUT'}
    $draftBoxes=([regex]::Matches([IO.File]::ReadAllText($cfg.Draft),'(?m)^- \[ \] ')).Count
    $t=Read-RepoText $r $ContractRel;$t=Set-Status $t 'In Progress' 'Complete'
    $boxes=([regex]::Matches($t,'(?m)^- \[ \] ')).Count;if($boxes-ne$draftBoxes){throw "CHECKBOX_COUNT $boxes, Draft has $draftBoxes"}
    $t=[regex]::Replace($t,'(?m)^- \[ \] ','- [x] ');$t=Add-StageEntry $t 'Verification Notes' (Get-Entry);Write-RepoText $r $ContractRel $t
    $lc=[regex]::Match([IO.File]::ReadAllText($cfg.Draft),'`(Last Completed: \*\*.+?\*\*)`').Groups[1].Value;if(!$lc){throw 'NO_LAST_COMPLETED'}
    Set-Manifest 'Active Change Request' 'None.';Set-Manifest 'Last Completed' $lc.Substring('Last Completed: '.Length);Update-Projections $r
    Save-Commit "${Id}: Complete locally verified contract ($($cfg.Suffix))"|Out-Null
    if(!(Read-RepoText $r '_ORVION_CANONICAL/manifest.md').Contains($lc)){throw 'LAST_COMPLETED_NOT_WRITTEN'}
}
'bind'{
    $cand=Invoke-RepoGit @('rev-parse','HEAD');if(Invoke-RepoGit @('status','--porcelain')){throw 'DIRTY_CHECKOUT'}
    $o=& pwsh -NoProfile -WorkingDirectory $r -File (Join-Path $r 'scripts/check_agent_continuity.ps1') -Gate -BindCandidate -Root $r -BaseRef $cfg.Main -HeadRef $cand 2>&1|Out-String;$code=$LASTEXITCODE
    Add-Content -LiteralPath $log -Value $o -Encoding utf8;Write-Say "BIND $($cfg.Main)..$cand exit=$code :: $(Get-Brief $o)";$o
    if($code){throw "BIND_FAILED $code"}
}}
