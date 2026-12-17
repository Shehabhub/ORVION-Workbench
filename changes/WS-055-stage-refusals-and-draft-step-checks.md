# Workbench Change Request - WS-055

## Status

[ ] Draft
[ ] Approved
[ ] In Progress
[x] Complete
[ ] Cancelled

## Objective

Make the stage tools refuse three mistakes when a Draft is made or reviewed, not after an hour of gates, repair the session archive that stopped every Finish, and add the WS-054 summary, with the scope of data/records/WS-055/CONTRACT.md section 4. (1) lib/lifecycle.ps1 Get-InfeasibleCriteria finds an acceptance criterion that pins the blob of _ORVION_CANONICAL/manifest.md or ai-map.json, which Complete itself rewrites; lib/Invoke-DraftRehearsal.ps1 and the approve and review stages of lib/Invoke-ContractStage.ps1 refuse it as CRITERION_NEVER_HOLDS_AT_COMPLETE. (2) The review stage refuses to write a verdict over a criterion that fails at HEAD (CRITERION_FAILS_AT_REVIEW), and a Delete step is logged as a deletion and proven absent instead of being asked for a blob. (3) lib/Invoke-DraftSteps.ps1 refuses an added line that holds a character the target repository's own range gate prohibits, and counts an anchor the way lib/apply-draft-steps.ps1 does, final newline included. (4) lib/Sync-Sessions.ps1 archives a transcript past 2 GB again: every read size comes from one function with 64-bit parameters, where an Int32 argument made each pass fail from 2026-12-04 to 12-16; lib/Pulse.ps1 shows logged archiver failures at the session start, where nobody saw the 11,134 of them. With them: one line of the Stop hook question in .claude/settings.json, three lines of docs/RUNBOOK.md section 9 (stop the local stack when no step needs it), and records/WS-054/README.md with its Organize -New header, docs/history/LOG.tsv row and records/README.md lines, so NO_SUMMARY holds once WS-055 is Complete. changes/README.md gets the WS-055 row Organize -Refresh writes. Benefit (DEC-30: learn from experience, least owner intervention): these mistakes cost SPEC-357 a criterion that could never hold and a Confirmed verdict over it, and SPEC-362 a cancelled and repeated Draft, and the archive failure stopped the sandbox Finish of this contract's frozen V3 and left the live session without its second copy; the next CRM contract is the first user.

Tier: Significant under DEC-12 (new permanent refusals in the stage runner, the rehearsal and the Draft generator; no change to authority, the judge, the lifecycle controller or the applier). Full method: V1 design, V2 adversarial and V3 refresh, all by Claude main (DEC-13; Codex skipped, D120), then this V4, the one corrective version of the frozen V3 (DEC-14; decided 2026-12-16 23:10 Cairo, data/decisions-inbox.md), in the third pass slot; its sandbox is fresh under DEC-23, because the frozen V3's one sandbox Finish ran no test and is never rerun; one causal mutant per changed production file; the consumer list of CONTRACT.md section 4; the Markdown guard; a retro. Authority: DEC-04 maintenance mode (real incidents and measured cost, CONTRACT.md section 2); the owner's delegation that the constitution decides in the owner's absence (data/records/batch6/owner-words/owner-2026-11-21-constitution-decides-in-my-absence.txt, SHA256 DB34F67C2AF82D9A9751597247ABEEBD74B4BBB1CC6F47291D2572FE080EEAB0) and the live AFK Mode run instruction; the owner's words of 2026-12-05 for the RUNBOOK lines; DEC-01, DEC-02, DEC-04, DEC-08, DEC-09, DEC-11, DEC-12, DEC-13, DEC-14, DEC-15, DEC-22, DEC-23, DEC-24, DEC-25, DEC-26, DEC-28, DEC-30, DEC-31 and DEC-33. Gate approvals are Claude main's under that delegation, labelled DELEGATED; no owner text is typed by an agent (DEC-02).

Number: WS-055. Intended contract: changes/WS-055-stage-refusals-and-draft-step-checks.md. It is allocated natively and is deliberately absent from Write Scope. Preparation leaves Active Workbench Contract: None.

Controller: WS-055 changes neither lib/Invoke-ContractLifecycle.ps1 nor lib/apply-draft-steps.ps1, so both roles run the baseline lib/Invoke-ContractLifecycle.ps1 and lib/apply-draft-steps.ps1 of de057f8 with the accepted judge lib/Test-WorkbenchChange.ps1 (SHA256 4E1F00E159B82ECDFDD0F0C542A08B71D77BBFE4ABAAB4B6B1B8377587017FD1, unchanged). Native Workbench.ps1 and the pinned evaluator keep every authority; any stage that does not print its expected result stops the run.
## Baseline

de057f82b9f9e3491e8861ff39699a6abe2587dc

## Write Scope

- .claude/settings.json
- changes/README.md
- docs/history/LOG.tsv
- docs/RUNBOOK.md
- lib/Invoke-ContractStage.ps1
- lib/Invoke-DraftRehearsal.ps1
- lib/Invoke-DraftSteps.ps1
- lib/lifecycle.ps1
- lib/Pulse.ps1
- lib/Sync-Sessions.ps1
- lib/test-draft-steps.ps1
- lib/test-lifecycle-failclosed.ps1
- lib/test-native-stage.ps1
- lib/test-pulse.ps1
- lib/test-sync-sessions-append.ps1
- records/README.md
- records/WS-054/README.md
- RESUME.md

## Out of Scope

Every path outside Write Scope apart from the native-allocated contract and native pointer transitions. In particular: any deletion of a tracked file; RESUME.md apart from the native pointer transitions; lib/apply-draft-steps.ps1, lib/Invoke-ContractLifecycle.ps1, lib/Test-WorkbenchChange.ps1, lib/Workbench.ps1 and every other lib/ file, test and hook not in Write Scope; every other function and case of the changed lib/ files; .claude/settings.json apart from the one Stop hook question line; docs/ apart from the one LOG.tsv row and the three RUNBOOK.md section 9 lines; every other row and line of changes/README.md and records/README.md; every other records/ file; every earlier LOG.tsv row; past changes/WS-0xx files; the root work/ folder; the owner's profile (%USERPROFILE%\.claude and %LOCALAPPDATA%\usage) and the agent memory; data/ (untracked); the seven legacy folders, Owner-Tools, the vault and every package; any OneDrive file; any CRM or ORVION change (DEC-08); any Supabase project, Primary or Founder Secondary; credentials, real sessions or events (DEC-09); Codex, subagents, RAM, power, environment-variable or scheduled-task changes; FE-0 and Phase 8; any push or release before both roles are Complete (DEC-25).

## Draft Assurance

V1: WS055-V1-CLAUDE-DESIGN-20261216-01 | 2026-12-16 | C:\Users\My Lab\Documents\GitHub\ORVION-Workbench\data\records\WS-055\assurance\V1\DRAFT.md | C80CE95C06AB026B5C4A60E2D9251754F3EE960BE6D3F4B56C21B6783C8C0B42
V2: WS055-V2-CLAUDE-ADVERSARIAL-20261216-01 | 2026-12-16 | C:\Users\My Lab\Documents\GitHub\ORVION-Workbench\data\records\WS-055\assurance\V2\DRAFT.md | 1392A4EF6C0BA0E33CDEDA43FF2C6B184A8AB7AC9C61B33C762583E843BCE234
V3: WS055-V4-CLAUDE-CORRECTIVE-20261216-01 | 2026-12-16 | C:\Users\My Lab\Documents\GitHub\ORVION-Workbench\data\records\WS-055\assurance\V4\DRAFT.md | SELECTED
Selected Version: V3

Significant tier (DEC-12, DEC-13): V1 design, V2 adversarial and V3 refresh, then one corrective V4, all by Claude main, claude-opus-5-5, because Codex is skipped by the owner (D120); nothing here is independent.
V1 pass 1, design: the scope of data/records/WS-055/CONTRACT.md section 4 from the frozen candidate cx\W55-c2 (built by data/records/WS-055/Make-Candidate.ps1 from evidence/candidate-2.patch at baseline de057f8, tree ac467431). Its four owning tests passed in the check of the first V1 text on this same tree: test-draft-steps 42, test-lifecycle-failclosed 14, test-markdown-consistency 162 and test-native-stage 48 assertions, and the four production mutants were killed (data/records/WS-055/assurance/V1-attempt2/claude-draft-check-attempt2-FAIL.json). Two faults were found and fixed before this text: an edit anchor holding the applier's own create sentence made the applier read the edit as a create (CREATE_DESTINATION_EXISTS, evidence/check-V1-attempt1-create-sentence.log; one line moved, candidate re-cut), and the check counted a masked name that the baseline file already publishes (it now counts only what the candidate adds). The old generator fails exactly the 5 new expectations (evidence/test-draft-steps-old-generator.log).
V2 pass 2, adversarial: V1's check PASS on tree ac467431 (data/records/WS-055/assurance/V1/claude-draft-check.json SHA256 6E0267E92A9E9B10984987C7C21A38601C0E858760C81A2699FEEA203EDB7726). One attack found a real fault, fixed in this text: the new review check read a criterion's file through the console code page, so under code page 437 a true criterion with non-ASCII text was refused and a false one could pass; it now reads Git as UTF-8 with Invoke-DraftGitText, refuses an unreadable file as the native gate does, and test-native-stage has a code page 437 case that fails on the V1 code and only there (evidence/v2-neg-old-decoding-test-native-stage.log, 1 FAIL) and passes on this code (evidence/v2-test-native-stage.log, 49 PASS). A second attack, on this contract's own words, found AC-04 false as first written in this version (data/records/WS-055/assurance/V2-rejected-1): it said no changed file holds the owner's e-mail, which lib/Invoke-DraftRehearsal.ps1 already publishes at the baseline as the ORVION Git identity; AC-04 now says what the check proves, that no changed file holds more than its baseline blob and this contract holds none. Only the contract text changed, so the tests and mutants of the rejected run are reused on an equal replay tree. Attacks that held: a prohibited character already in the baseline file is still refused when the contract text adds it again; the character class is read from the target's own gate, an unreadable class refuses, and a target without that gate is skipped; a Delete step's null blob is proven by absence (COMMITTED_DELETE_MISSING); the four production files use no StrictMode, so a missing count is 0; the keyed checks of manifest.md and ai-map.json are skipped here and left to the native gate. New tree 2251cdbb, candidate.patch SHA256 9A961B2CC4EFA9745677D9119BE3BF31CB2AA9523DC257808D81B24EF28676D6.
V3 pass 3, evidence refresh: V2's check PASS (data/records/WS-055/assurance/V2/claude-draft-check.json SHA256 0D5266E647161397755D892AE29F887357E906B53A1DFA9D0D1DD2DD874EEA33), the tests and mutants reused from its rejected first text on an equal tree; live on 2026-12-16 origin/main and the Original HEAD are de057f8, the Original carries only the 6 uncommitted paths this contract lands (saved as data/records/workbench-pending-2026-12-16/pending.patch, restored to HEAD before its Begin), host PowerShell 7.6.8, git 2.56.1.windows.1; no content change since V2; frozen and confirmed.
V4, the one corrective version (DEC-14) of the frozen V3 (data/records/WS-055/assurance/V3/DRAFT.md SHA256 D3939BECF93C515BD430559F51559FF6F7D73F989DFF274F2B823218E7BAE4B1), fills the third pass slot, made after that V3's one sandbox Finish stopped before any test on WB_REQUIRED_HUNT_FAILED (data/records/WS-055/lifecycle-sandbox-v3-failed.txt). The cause is outside the V3 candidate and proven: lib/Sync-Sessions.ps1 chose an Int32 overload of [Math]::Min for a transcript past 2 GB, so every archiver pass failed since 2026-12-04 and Hunt found its error log. Hiding the cause was refused; V4 adds its repair, its regression cases on sparse files just past 2^31 bytes and one session-start line, 4 files (lib/Sync-Sessions.ps1, lib/Pulse.ps1 and their tests). The other 13 files are byte-equal to V3's. V4 binds the V1 and V2 digests above. New tree 94eb960a, candidate.patch SHA256 B844D7E84EB4CF2D0B9D21586FB7C6DA8DCACBC0EA796A90A3FB75235C42D846.

## Execution Context

Original Root: C:\Users\My Lab\Documents\GitHub\ORVION-Workbench
Sandbox Parent: C:\Users\My Lab\Documents\GitHub\ORVION-Workbench-temporary\sb\W55b\sb
Tests Root: C:\Users\My Lab\Documents\GitHub\ORVION-Workbench-temporary\sb\W55b\t
Temp Root: C:\Users\My Lab\Documents\GitHub\ORVION-Workbench-temporary\sb\W55b\tmp
Runtime Root: C:\Users\My Lab\Documents\GitHub\ORVION-Workbench-temporary\sb\W55b\runtime
PowerShell Version: 7.6.8
Git Version: git version 2.56.1.windows.1
Minimum Physical GB: 0.001
Minimum Commit GB: 0.001

## Implementation Steps

Apply the literal file steps with the accepted baseline lib/apply-draft-steps.ps1 -Draft <this immutable Draft> -Root <admitted checkout>; the values are the actual admitted absolute paths, never the authoring clone. Steps run in printed order. Every payload is inline, so replay needs no source file. The Execution Context floors carry the owner's removal of every RAM minimum (2026-11-07): the evaluator accepts any value above 0, so 0.001 GB stands for none. PowerShell 7.6.8 is the portable host in ORVION-Workbench-temporary\tools\pwsh-portable-7.6.8, which WS-034 and WS-040 to WS-054 ran; git 2.56.1 is the live machine version. RESUME.md has no step: it is in Write Scope only for the native pointer transitions, and the normalized-resume criterion below pins its route equal to the baseline across Approval and Complete.

1. Check whether `.claude/settings.json` contains `"prompt": "Check one reply of an agent working on ORVION. Hook input: $ARGUMENTS. If stop_hook_active is true, answer {\"ok\": true}. Read last_assistant_message. If it claims no result, completion, test outcome, approval or fact taken from a tool, agent or web page, answer {\"ok\": true}. Otherwise answer {\"ok\": false, \"reason\": \"...\"} when one of these holds, the reason naming the rule and quoting the sentence to fix: DEC-33 rule 4, it acts on or claims an approval that the owner's live message or a recorded delegation does not give; DEC-33 rule 5, it states another agent's, tool's or page's claim as verified fact without saying whose claim it is; DEC-33 rule 10, it says done, passed, proven or fixed without naming how it was checked and the artifact that shows it. Else answer {\"ok\": true}. End every reason with: The owner already saw the reply, so send only the corrected sentence, never the whole reply again.",`; if so record Already Applied when its Git blob is 185b768eb1b0f3608e3e7a2c97aec71cd07845af, and otherwise stop and report. Otherwise make exactly this one edit (land this exact frozen WS-055 candidate output), each matched once, and change nothing else:

   a) replace the line
   ```text
               "prompt": "Check one reply of an agent working on ORVION. Hook input: $ARGUMENTS. If stop_hook_active is true, answer {\"ok\": true}. Read last_assistant_message. If it claims no result, completion, test outcome, approval or fact taken from a tool, agent or web page, answer {\"ok\": true}. Otherwise answer {\"ok\": false, \"reason\": \"...\"} when one of these holds, the reason naming the rule and quoting the sentence to fix: DEC-33 rule 4, it acts on or claims an approval that the owner's live message or a recorded delegation does not give; DEC-33 rule 5, it states another agent's, tool's or page's claim as verified fact without saying whose claim it is; DEC-33 rule 10, it says done, passed, proven or fixed without naming how it was checked and the artifact that shows it. Else answer {\"ok\": true}.",
   ```
   with
   ```text
               "prompt": "Check one reply of an agent working on ORVION. Hook input: $ARGUMENTS. If stop_hook_active is true, answer {\"ok\": true}. Read last_assistant_message. If it claims no result, completion, test outcome, approval or fact taken from a tool, agent or web page, answer {\"ok\": true}. Otherwise answer {\"ok\": false, \"reason\": \"...\"} when one of these holds, the reason naming the rule and quoting the sentence to fix: DEC-33 rule 4, it acts on or claims an approval that the owner's live message or a recorded delegation does not give; DEC-33 rule 5, it states another agent's, tool's or page's claim as verified fact without saying whose claim it is; DEC-33 rule 10, it says done, passed, proven or fixed without naming how it was checked and the artifact that shows it. Else answer {\"ok\": true}. End every reason with: The owner already saw the reply, so send only the corrected sentence, never the whole reply again.",
   ```

   The resulting file's Git blob is 185b768eb1b0f3608e3e7a2c97aec71cd07845af.

2. Check whether `changes/README.md` contains `| WS-055-stage-refusals-and-draft-step-checks.md | contracts | Workbench Change Request - WS-055 | - | - |`; if so record Already Applied when its Git blob is 8f4cb57556a651a78e2de575df55f5bb3071e770, and otherwise stop and report. Otherwise make exactly this one edit (land this exact frozen WS-055 candidate output), each matched once, and change nothing else:

   a) immediately after the line
   ```text
   | WS-054-save-state-read-only-folders.md | contracts | Workbench Change Request - WS-054 | - | - |
   ```
   insert
   ```text
   | WS-055-stage-refusals-and-draft-step-checks.md | contracts | Workbench Change Request - WS-055 | - | - |
   ```

   The resulting file's Git blob is 8f4cb57556a651a78e2de575df55f5bb3071e770.

3. Check whether `docs/history/LOG.tsv` contains `2026-12-16T12:52:50Z	new	workbench	-	records/WS-054	WS-055	WS-055 WS-054 summary	E132512D24EA3B9E8EE32501230C6A48DA2FAD1673177CE04A6377F64F023E45`; if so record Already Applied when its Git blob is c88622733621f95bc827f056546a7835dbd011d4, and otherwise stop and report. Otherwise make exactly this one edit (land this exact frozen WS-055 candidate output), each matched once, and change nothing else:

   a) immediately after the line
   ```text
   2026-11-28T17:35:27Z	new	workbench	-	records/WS-053	WS-054	WS-054 WS-053 summary	CE4312748D9C505CFBE368607C27FF8623D6BE60A003807AE30794E6EFB2B28F
   ```
   insert
   ```text
   2026-12-16T12:52:50Z	new	workbench	-	records/WS-054	WS-055	WS-055 WS-054 summary	E132512D24EA3B9E8EE32501230C6A48DA2FAD1673177CE04A6377F64F023E45
   ```

   The resulting file's Git blob is c88622733621f95bc827f056546a7835dbd011d4.

4. Check whether `docs/RUNBOOK.md` contains `Owner 2026-12-05: when no step needs the stack, stop it to free host memory (from the CRM repository,`; if so record Already Applied when its Git blob is 14510b6f79ab95530ea5e93a955928b37e3b2d91, and otherwise stop and report. Otherwise make exactly this one edit (land this exact frozen WS-055 candidate output), each matched once, and change nothing else:

   a) immediately after the line
   ```text
     volumes, reset destructively or touch another project; nothing here is a standing privilege beyond that.
   ```
   insert
   ```text
     Owner 2026-12-05: when no step needs the stack, stop it to free host memory (from the CRM repository,
     `npx supabase stop`, which keeps the data volumes; never `--no-backup`), and start it again with `npx supabase start`
     before a step needs it. The containers are recreated, the data stays. Why: the 16 GB host starved the FE-6 S5 gate.
   ```

   The resulting file's Git blob is 14510b6f79ab95530ea5e93a955928b37e3b2d91.

5. Check whether `lib/Invoke-ContractStage.ps1` contains `$bad=Get-InfeasibleCriteria $text;if($bad.Count){throw "CRITERION_NEVER_HOLDS_AT_COMPLETE $($bad-join'; ')"}`; if so record Already Applied when its Git blob is 648a869f006b8709a79092ae60202c1975487849, and otherwise stop and report. Otherwise make exactly these 4 edits (land this exact frozen WS-055 candidate output), each matched once, and change nothing else:

   a) immediately after the line
   ```text
       $text=[IO.File]::ReadAllText($cfg.Draft);$n=0
   ```
   insert
   ```text
       $bad=Get-InfeasibleCriteria $text;if($bad.Count){throw "CRITERION_NEVER_HOLDS_AT_COMPLETE $($bad-join'; ')"}
   ```

   b) replace the line
   ```text
       $i=1;foreach($f in $files.Keys){$i++;$lines+="- Step $i Applied: ``$f`` edited exactly as the step states; blob $($files[$f]) ($($num[$f]))."}
   ```
   with
   ```text
       # A Delete step (apply-draft-steps WS-052) plans the null blob: logged as a deletion and proven absent from HEAD.
       $gone='0'*40
       $i=1;foreach($f in $files.Keys){$i++;$lines+=if($files[$f]-eq$gone){"- Step $i Applied: ``$f`` deleted exactly as the step states, after its baseline blob was verified ($($num[$f]))."}else{"- Step $i Applied: ``$f`` edited exactly as the step states; blob $($files[$f]) ($($num[$f]))."}}
   ```

   c) replace the line
   ```text
       foreach($f in $files.Keys){if((Invoke-RepoGit @('rev-parse',"HEAD:$f"))-ne$files[$f]){throw "COMMITTED_BLOB_MISMATCH $f"}}
   ```
   with
   ```text
       foreach($f in $files.Keys){if($files[$f]-eq$gone){if(@(Invoke-RepoGit @('ls-tree','--name-only','HEAD','--',$f)).Count){throw "COMMITTED_DELETE_MISSING $f"};continue}
           if((Invoke-RepoGit @('rev-parse',"HEAD:$f"))-ne$files[$f]){throw "COMMITTED_BLOB_MISMATCH $f"}}
   ```

   d) immediately after the line
   ```text
       $e=Get-Entry;if($e-notmatch'Verdict: Confirmed Complete'){throw 'NO_VERDICT'}
   ```
   insert
   ```text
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
   ```

   The resulting file's Git blob is 648a869f006b8709a79092ae60202c1975487849.

6. Check whether `lib/Invoke-DraftRehearsal.ps1` contains `$bad=Get-InfeasibleCriteria ([IO.File]::ReadAllText($DraftFile));if($bad.Count){throw "CRITERION_NEVER_HOLDS_AT_COMPLETE $($bad-join'; ')"}`; if so record Already Applied when its Git blob is f0c0aad3bde99d00ece4cd6c1c2ab2fbdadb3385, and otherwise stop and report. Otherwise make exactly this one edit (land this exact frozen WS-055 candidate output), each matched once, and change nothing else:

   a) immediately after the line
   ```text
   $Name="rig-$Repo";$Rel="changes/$Id-$Slug.md"
   ```
   insert
   ```text
   $bad=Get-InfeasibleCriteria ([IO.File]::ReadAllText($DraftFile));if($bad.Count){throw "CRITERION_NEVER_HOLDS_AT_COMPLETE $($bad-join'; ')"}
   ```

   The resulting file's Git blob is f0c0aad3bde99d00ece4cd6c1c2ab2fbdadb3385.

7. Check whether `lib/Invoke-DraftSteps.ps1` contains `# matched 5 times as a substring, contract-A rehearsal 2026-10-20). Git's output loses the final newline that the applier`; if so record Already Applied when its Git blob is f666edf7c66393cb1318086b18e81a28ed500107, and otherwise stop and report. Otherwise make exactly these 4 edits (land this exact frozen WS-055 candidate output), each matched once, and change nothing else:

   a) replace the lines
   ```text
       # matched 5 times as a substring, contract-A rehearsal 2026-10-20).
       function Count-Block([string[]]$B){([regex]::Matches(($cur-join"`n"),[regex]::Escape($B-join"`n"))).Count}
   ```
   with
   ```text
       # matched 5 times as a substring, contract-A rehearsal 2026-10-20). Git's output loses the final newline that the applier
       # still searches, so it is put back: a last line plus an empty line passed here and failed there (SPEC-362).
       function Count-Block([string[]]$B){([regex]::Matches((($cur-join"`n")+"`n"),[regex]::Escape($B-join"`n"))).Count}
   ```

   b) immediately after the lines
   ```text
       $parts
   }
   ```
   insert
   ```text
   # The target repository's own range gate refuses these characters in an added line, and a later commit cannot repair a
   # range; the class is read from that gate, so the two cannot differ (SPEC-362: four literal U+FEFF reached the bind).
   function Assert-DraftCharacters([string]$Sb,[string]$File,[string]$Text){
       $gate=Join-Path $Sb 'scripts/check_agent_continuity.ps1'
       if(!(Test-Path -LiteralPath $gate -PathType Leaf)){return}
       $class=[regex]::Match([IO.File]::ReadAllText($gate),"ProhibitedCharacter='([^']+)'").Groups[1].Value
       if(!$class){throw 'GATE_CHARACTER_CLASS_UNREADABLE'}
       $hit=[regex]::Match($Text,$class)
       if($hit.Success){throw ("DRAFT_PROHIBITED_CHARACTER:{0} U+{1:X4}"-f$File,[int][char]$hit.Value[0])}
   }
   ```

   c) immediately after the line
   ```text
           if($content-match'(?m)^\s*```'){throw "CREATE_FENCE_UNSUPPORTED:$File"}
   ```
   insert
   ```text
           Assert-DraftCharacters $Sb $File $content
   ```

   d) immediately after the line
   ```text
       $n=0;foreach($p in $e){$n++;$body+="   $([char](96+$n))) $p`n`n"}
   ```
   insert
   ```text
       Assert-DraftCharacters $Sb $File $body
   ```

   The resulting file's Git blob is f666edf7c66393cb1318086b18e81a28ed500107.

8. Check whether `lib/lifecycle.ps1` contains `# Complete rewrites the manifest and regenerates ai-map.json, so a criterion that pins either blob can never hold at`; if so record Already Applied when its Git blob is 50b8439beae283056a9dfe27d7bfee9581555b85, and otherwise stop and report. Otherwise make exactly this one edit (land this exact frozen WS-055 candidate output), each matched once, and change nothing else:

   a) immediately after the lines
   ```text
       Write-RepoText $Root $manifestRel ($t.Remove($m[0].Index,$m[0].Length).Insert($m[0].Index,"${Key}: $Value"))
   }
   ```
   insert
   ```text
   # Complete rewrites the manifest and regenerates ai-map.json, so a criterion that pins either blob can never hold at
   # Complete (SPEC-357 criterion 16, 2026-12-12: a repeat of event draft-pins-blob-of-file-later-step-edits). Returns the
   # offending Acceptance Criteria checks; the rehearsal, approve and review refuse on any.
   function Get-InfeasibleCriteria([string]$Text){
       $ac=[regex]::Match(($Text-replace"`r`n","`n"),'(?s)\n## Acceptance Criteria\n(.+?)\n## ').Groups[1].Value
       @([regex]::Matches($ac,'`check: blob (_ORVION_CANONICAL/manifest\.md|ai-map\.json) [0-9a-f]{40}`')|ForEach-Object{$_.Value})
   }
   ```

   The resulting file's Git blob is 50b8439beae283056a9dfe27d7bfee9581555b85.

9. Check whether `lib/Pulse.ps1` contains `$syncLog=Join-Path $Root 'work\sync-errors.log'  # a running archiver can still fail every pass (2026-12-04 to 12-16, unseen)`; if so record Already Applied when its Git blob is dbbfabe5d582c7e07faa1cbce43e968f9d3a328a, and otherwise stop and report. Otherwise make exactly this one edit (land this exact frozen WS-055 candidate output), each matched once, and change nothing else:

   a) replace the line
   ```text
   "running  archiver $(if($follow){"following (pid $($follow[0].ProcessId))"}else{'NOT running (start a session or: Sync-Sessions.ps1 -Follow)'}); timed runs: $(if($timed){$timed-join' | '}else{'none'}); host: $([math]::Round($os.FreePhysicalMemory/1MB,1)) GB free, commit headroom $([math]::Round($os.FreeVirtualMemory/1MB,1)) GB"
   ```
   with
   ```text
   $syncLog=Join-Path $Root 'work\sync-errors.log'  # a running archiver can still fail every pass (2026-12-04 to 12-16, unseen)
   $syncFailed=if((Test-Path -LiteralPath $syncLog)-and(Get-Item -LiteralPath $syncLog).Length){"; archiver FAILING: $([IO.File]::ReadAllLines($syncLog).Count) failure(s) in work\sync-errors.log, last $([IO.File]::GetLastWriteTimeUtc($syncLog).ToString('yyyy-MM-dd HH:mm')) UTC"}
   "running  archiver $(if($follow){"following (pid $($follow[0].ProcessId))"}else{'NOT running (start a session or: Sync-Sessions.ps1 -Follow)'})$syncFailed; timed runs: $(if($timed){$timed-join' | '}else{'none'}); host: $([math]::Round($os.FreePhysicalMemory/1MB,1)) GB free, commit headroom $([math]::Round($os.FreeVirtualMemory/1MB,1)) GB"
   ```

   The resulting file's Git blob is dbbfabe5d582c7e07faa1cbce43e968f9d3a328a.

10. Check whether `lib/Sync-Sessions.ps1` contains `function Get-Chunk([long]$Most,[long]$Left){[int][Math]::Min($Most,$Left)}  # both long: Math.Min follows its first argument's type, and as Int32 fails past 2 GB`; if so record Already Applied when its Git blob is 417373657d17ee8cd1bbcaed7f234c28efa5c809, and otherwise stop and report. Otherwise make exactly these 9 edits (land this exact frozen WS-055 candidate output), each matched once, and change nothing else:

   a) immediately after the line
   ```text
   function Open-Shared([string]$Path){[IO.File]::Open($Path,'Open','Read','ReadWrite,Delete')}  # live sessions hold their file open
   ```
   insert
   ```text
   function Get-Chunk([long]$Most,[long]$Left){[int][Math]::Min($Most,$Left)}  # both long: Math.Min follows its first argument's type, and as Int32 fails past 2 GB
   ```

   b) replace the line
   ```text
           $n=[int][Math]::Min(1MB,$left);$a=New-Object byte[] $n;$b=New-Object byte[] $n
   ```
   with
   ```text
           $n=Get-Chunk 1MB $left;$a=New-Object byte[] $n;$b=New-Object byte[] $n
   ```

   c) replace the line
   ```text
           $n=[int][Math]::Min($buf.Length,$pos-$Floor);$Stream.Position=$pos-$n;$got=0
   ```
   with
   ```text
           $n=Get-Chunk $buf.Length ($pos-$Floor);$Stream.Position=$pos-$n;$got=0
   ```

   d) replace the line
   ```text
               $end=Find-LineEnd $in $in.Length $(if($same){[Math]::Max(0,$have)}else{0})  # a line still being written waits
   ```
   with
   ```text
               $end=Find-LineEnd $in $in.Length $(if($same){[Math]::Max([long]0,$have)}else{0})  # a line still being written waits
   ```

   e) replace the line
   ```text
           $from=[Math]::Max(0,$have);if($end-le$from){return $false}
   ```
   with
   ```text
           $from=[Math]::Max([long]0,$have);if($end-le$from){return $false}
   ```

   f) replace the line
   ```text
               while($left-gt0){$r=$in.Read($buf,0,[int][Math]::Min($buf.Length,$left));if(!$r){break};$out.Write($buf,0,$r);$left-=$r};$out.Flush($true)}
   ```
   with
   ```text
               while($left-gt0){$r=$in.Read($buf,0,(Get-Chunk $buf.Length $left));if(!$r){break};$out.Write($buf,0,$r);$left-=$r};$out.Flush($true)}
   ```

   g) replace the line
   ```text
   function Get-HeadHash([string]$Path){$fs=Open-Shared $Path;try{$n=[int][Math]::Min(4096,$fs.Length);$b=New-Object byte[] $n;$null=$fs.Read($b,0,$n);[Convert]::ToHexString([Security.Cryptography.SHA256]::HashData($b))}finally{$fs.Close()}}
   ```
   with
   ```text
   function Get-HeadHash([string]$Path){$fs=Open-Shared $Path;try{$n=Get-Chunk 4096 $fs.Length;$b=New-Object byte[] $n;$null=$fs.Read($b,0,$n);[Convert]::ToHexString([Security.Cryptography.SHA256]::HashData($b))}finally{$fs.Close()}}
   ```

   h) replace the line
   ```text
               $fs.Position=$pos;$n=[int][Math]::Min($buf.Length,$limit-$pos);$got=0
   ```
   with
   ```text
               $fs.Position=$pos;$n=Get-Chunk $buf.Length ($limit-$pos);$got=0
   ```

   i) replace the line
   ```text
           secretHits=0;secretNames=@();bytes=0;lines=0;raw='';sha256='';metaBytes=0;headHash=''}
   ```
   with
   ```text
           secretHits=0;secretNames=@();bytes=0;lines=0;raw='';sha256='';metaBytes=[long]0;headHash=''}
   ```

   The resulting file's Git blob is 417373657d17ee8cd1bbcaed7f234c28efa5c809.

11. Check whether `lib/test-draft-steps.ps1` contains `# The target repository's range gate owns the refused characters; a repository without that gate has no such class.`; if so record Already Applied when its Git blob is b514c4230cfa9553745be99adf77306ec3cd827b, and otherwise stop and report. Otherwise make exactly these 2 edits (land this exact frozen WS-055 candidate output), each matched once, and change nothing else:

   a) immediately after the lines
   ```text
       Assert-DraftCase 'two None lines are refused' ($x.Code-ne0-and$x.Text-match'POINTER_NONE_COUNT:2') $x.Text
   }
   ```
   insert
   ```text
   # The target repository's range gate owns the refused characters; a repository without that gate has no such class.
   function Test-CharacterCases{
       $bom=[string][char]0xFEFF;$class='[\x00-\x08\x0B\x0C\x0E-\x1F\x7F-\x9F\uFEFF]'
       foreach($case in @(@('gate',"`$script:ProhibitedCharacter='$class'`n",'DRAFT_PROHIBITED_CHARACTER:'),@('gate-unreadable',"none`n",'GATE_CHARACTER_CLASS_UNREADABLE'),@('no-gate','',''))){
           $r=Join-Path $root "characters-$($case[0])";New-Item -ItemType Directory -Force (Join-Path $r 'scripts')|Out-Null
           git -C $r init -q;git -C $r config core.autocrlf false
           [IO.File]::WriteAllText("$r\f.txt","MARK`nold`n");if($case[1]){[IO.File]::WriteAllText("$r\scripts\check_agent_continuity.ps1",$case[1])}
           git -C $r add .;git -C $r -c user.name=t -c user.email=t@t commit -qm base
           [IO.File]::WriteAllText("$r\f.txt","MARK`na$($bom)b`n");[IO.File]::WriteAllText("$r\new.txt","MARK`na$([char]0x1B)b`n")
           foreach($f in 'f.txt','new.txt'){
               $said=try{[void](Get-DraftFileStep $r $f 'MARK' 'characters');''}catch{$_.Exception.Message}
               Assert-DraftCase "characters $($case[0]) $f" $(if($case[2]){$said.StartsWith($case[2])}else{$said-ceq''}) $said
           }
           if($case[0]-ceq'gate'){
               [IO.File]::WriteAllText("$r\f.txt","MARK`nclean`ttext`n")
               Assert-DraftCase 'characters gate passes clean text' ((Get-DraftFileStep $r 'f.txt' 'MARK' 'characters').Text.Contains('clean'))
           }
       }
   }
   ```

   b) immediately after the line
   ```text
       }finally{[Console]::OutputEncoding=$savedEncoding}
   ```
   insert
   ```text
       # SPEC-362: "}" plus an empty line also occurs at the end of the file, where only the applier saw its final newline.
       Test-Case 'anchor-repeated-at-the-final-newline' "MARK`n}`n`nx`n}`n" "MARK`n}`n`nnew`nx`n}`n"
       Test-CharacterCases
   ```

   The resulting file's Git blob is b514c4230cfa9553745be99adf77306ec3cd827b.

12. Check whether `lib/test-lifecycle-failclosed.ps1` contains `# 5. A criterion that pins the manifest or ai-map blob never holds at Complete (SPEC-357 criterion 16, 2026-12-12).`; if so record Already Applied when its Git blob is 7f8f8056a72802a70ee29445c1500b95cad90fae, and otherwise stop and report. Otherwise make exactly this one edit (land this exact frozen WS-055 candidate output), each matched once, and change nothing else:

   a) immediately after the line
   ```text
   }finally{Remove-Item -LiteralPath $tmp -Recurse -Force -ErrorAction SilentlyContinue;Remove-Item -LiteralPath $cfg,(Join-Path ([IO.Path]::GetTempPath()) 'SPEC-0-lifecycle.log') -Force -ErrorAction SilentlyContinue}
   ```
   insert
   ```text
   # 5. A criterion that pins the manifest or ai-map blob never holds at Complete (SPEC-357 criterion 16, 2026-12-12).
   $ac="# X`n`n## Acceptance Criteria`n`n- [ ] Pins. ``check: blob _ORVION_CANONICAL/manifest.md $('0'*40)```n- [ ] Ok. ``check: has a.md ""x""```n`n## Execution Log`n"
   Test-Case 'T5 a manifest blob pin is refused' ((Get-InfeasibleCriteria $ac).Count-eq1)
   Test-Case 'T5 an ai-map blob pin is refused' ((Get-InfeasibleCriteria ($ac-replace'_ORVION_CANONICAL/manifest\.md','ai-map.json')).Count-eq1)
   Test-Case 'T5 has checks and other blob pins pass' ((Get-InfeasibleCriteria ($ac-replace'_ORVION_CANONICAL/manifest\.md','a.md')).Count-eq0)
   Test-Case 'T5 a pin outside Acceptance Criteria is not judged' ((Get-InfeasibleCriteria ($ac-replace'## Acceptance Criteria','## Steps')).Count-eq0)
   # The rehearsal refuses such a Draft before it clones anything; without the refusal this Draft stops later, at NO_FILE_STEPS.
   $pinDraft=Join-Path ([IO.Path]::GetTempPath()) "orvion-pin-$([guid]::NewGuid().ToString('N').Substring(0,8)).md"
   try{[IO.File]::WriteAllText($pinDraft,$ac)
       $out=& pwsh -NoProfile -File (Join-Path $PSScriptRoot 'Invoke-DraftRehearsal.ps1') -Repo platinum -Base ('0'*40) -Id SPEC-0 -Slug x -DraftFile $pinDraft -EvidenceDir ([IO.Path]::GetTempPath()) 2>&1|Out-String;$code=$LASTEXITCODE
       Test-Case 'T5 the rehearsal refuses the pin before it clones' ($code-ne0-and$out-match'CRITERION_NEVER_HOLDS_AT_COMPLETE') ($out.Trim()-split"`n"|Select-Object -Last 3)
   }finally{Remove-Item -LiteralPath $pinDraft -Force -ErrorAction SilentlyContinue}
   ```

   The resulting file's Git blob is 7f8f8056a72802a70ee29445c1500b95cad90fae.

13. Check whether `lib/test-native-stage.ps1` contains `function New-StageFixture([string]$Name,[switch]$Outside,[switch]$RefuseBoot,[string]$Clause='',[string]$BootScript='',[switch]$Delete){`; if so record Already Applied when its Git blob is 5f78c974ef5a64a9abc5056592a48fdd259fa28e, and otherwise stop and report. Otherwise make exactly these 7 edits (land this exact frozen WS-055 candidate output), each matched once, and change nothing else:

   a) replace the line
   ```text
   function New-StageFixture([string]$Name,[switch]$Outside,[switch]$RefuseBoot,[string]$Clause='',[string]$BootScript=''){
   ```
   with
   ```text
   function New-StageFixture([string]$Name,[switch]$Outside,[switch]$RefuseBoot,[string]$Clause='',[string]$BootScript='',[switch]$Delete){
   ```

   b) replace the line
   ```text
       [IO.File]::WriteAllText((Join-Path $dir '.gitignore'),".orvion-local-certification.json`n")
   ```
   with
   ```text
       [IO.File]::WriteAllText((Join-Path $dir '.gitignore'),"# kept $([char]0x2014) UTF-8`n.orvion-local-certification.json`n")
   ```

   c) immediately after the line
   ```text
   param([switch]$Boot,[switch]$Gate,[string]$Root,[string]$BaseRef,[string]$HeadRef)
   ```
   insert
   ```text
   # The character class of the real gates, which the Draft generator reads: $script:ProhibitedCharacter='[\x00-\x08\x0B\x0C\x0E-\x1F]'
   ```

   d) replace the line
   ```text
       $target=if($Outside){'a.txt'}else{'new.txt'}
   ```
   with
   ```text
       if($Delete){$step=[pscustomobject]@{Text='Delete `a.txt`, whose baseline Git blob is '+@(Read-StageGit $dir @('rev-parse','HEAD:a.txt'))[0]+'.';Blob='0'*40};$Clause="has .gitignore `"kept $([char]0x2014) UTF-8`""}
       $target=if($Outside-or$Delete){'a.txt'}else{'new.txt'}
       $kept=if($Delete){'new.txt'}else{'a.txt'}
   ```

   e) replace the line
   ```text
   - ``a.txt``
   ```
   with
   ```text
   - ``$kept``
   ```

   f) immediately after the line
   ```text
       Assert-Stage 'a named line absent from the log refuses' ($blocked.Exit-ne0-and$blocked.Output-match'CONSISTENCY_ACCEPTED_LINE_ABSENT'-and$blocked.Head-ceq$absent.Head) $blocked.Output
   ```
   insert
   ```text
       $pinned=New-ApprovalFixture 'approval-pinned' 'PASS'
       [IO.File]::WriteAllText($pinned.Draft,[IO.File]::ReadAllText($pinned.Draft).Replace("check: blob new.txt $($pinned.Blob)","check: blob ai-map.json $($pinned.Blob)"))
       $oldConfig=Import-PowerShellDataFile $pinned.Config;$pinnedBlob=@(Read-StageGit $pinned.Root @('hash-object','--path=changes/SPEC-1-probe.md','--',$pinned.Draft))[0]
       [IO.File]::WriteAllText($pinned.Config,[IO.File]::ReadAllText($pinned.Config).Replace($oldConfig.Sha,(Get-FileHash -LiteralPath $pinned.Draft).Hash).Replace($oldConfig.Blob,$pinnedBlob))
       $pinned.Head=@(Read-StageGit $pinned.Root @('rev-parse','HEAD'))[0];$blocked=Invoke-StageFixture $pinned -Stage approve
       Assert-Stage 'approval refuses a criterion that Complete itself breaks, before allocation (SPEC-357)' ($blocked.Exit-ne0-and$blocked.Output-match'CRITERION_NEVER_HOLDS_AT_COMPLETE'-and$blocked.Head-ceq$pinned.Head-and!(Test-Path (Join-Path $pinned.Root 'changes/SPEC-1-probe.md'))) $blocked.Output
   ```

   g) immediately after the line
   ```text
       Assert-Stage 'printed failed criterion is a nonzero observation even when stub native Gate returns success' ($bad.Exit-eq1-and$bad.Output-match'criterion blob new.txt: FAILS')
   ```
   insert
   ```text
       $wrongHead=@(Read-StageGit $wrong.Root @('rev-parse','HEAD'))[0];$blocked=Invoke-StageFixture $wrong -Stage review -Entry $reviewEntry
       Assert-Stage 'a Confirmed verdict never stands over a criterion that fails at HEAD' ($blocked.Exit-ne0-and$blocked.Output-match'CRITERION_FAILS_AT_REVIEW blob new.txt'-and$blocked.Head-ceq$wrongHead) $blocked.Output
       $deleted=New-StageFixture deleted -Delete;$done=Invoke-StageFixture $deleted
       Assert-Stage 'a Delete step commits the deletion and is logged as one, not as an edit with a null blob' ($done.Exit-eq0-and!@(Read-StageGit $deleted.Root @('ls-tree','--name-only','HEAD','--','a.txt')).Count-and[IO.File]::ReadAllText((Join-Path $deleted.Root 'changes/SPEC-1-probe.md')).Contains('`a.txt` deleted exactly as the step states, after its baseline blob was verified (0 insertions, 1 deletions)')) $done.Output
       Set-StubReceipt $deleted;$savedEncoding=[Console]::OutputEncoding
       try{[Console]::OutputEncoding=[Text.Encoding]::GetEncoding(437);$done=Invoke-StageFixture $deleted -Stage review -Entry $reviewEntry}finally{[Console]::OutputEncoding=$savedEncoding}
       Assert-Stage 'a criterion with non-ASCII text is judged by the UTF-8 bytes of the file under a CP437 console' ($done.Exit-eq0-and@(Read-StageGit $deleted.Root @('log','-1','--format=%s'))[0]-match'Review Confirmed Complete') $done.Output
   ```

   The resulting file's Git blob is 5f78c974ef5a64a9abc5056592a48fdd259fa28e.

14. Check whether `lib/test-pulse.ps1` contains `Assert-PulseCheck 'an archiver without logged failures says nothing about them' ($pulseObserved.Text-notmatch'archiver FAILING') $pulseObserved.Text`; if so record Already Applied when its Git blob is bc8d078e12892f2adcc25f2fa5e7143e2a961df9, and otherwise stop and report. Otherwise make exactly this one edit (land this exact frozen WS-055 candidate output), each matched once, and change nothing else:

   a) immediately after the lines
   ```text
       Set-PulseFixtureEvents @()
       $pulseObserved=Invoke-PulseCheck
   ```
   insert
   ```text
       Assert-PulseCheck 'an archiver without logged failures says nothing about them' ($pulseObserved.Text-notmatch'archiver FAILING') $pulseObserved.Text
       $pulseSyncLog=Join-Path $pulseFixture 'work/sync-errors.log';[void][IO.Directory]::CreateDirectory((Split-Path $pulseSyncLog));[IO.File]::WriteAllText($pulseSyncLog,"one`ntwo`n")
       $pulseFailing=Invoke-PulseCheck;[IO.File]::Delete($pulseSyncLog)
       Assert-PulseCheck 'logged archiver failures are shown with their count' ($pulseFailing.Exit-eq0-and$pulseFailing.Text-match'(?m)^running .*archiver FAILING: 2 failure\(s\)') $pulseFailing.Text
   ```

   The resulting file's Git blob is bc8d078e12892f2adcc25f2fa5e7143e2a961df9.

15. Check whether `lib/test-sync-sessions-append.ps1` contains `# completed, a rewritten source keeps the old copy, the incremental index equals a full read, and a transcript past 2 GB grows.`; if so record Already Applied when its Git blob is 41b9f366f14293463217c61b234afa2b86ca05d0, and otherwise stop and report. Otherwise make exactly these 2 edits (land this exact frozen WS-055 candidate output), each matched once, and change nothing else:

   a) replace the line
   ```text
   # completed, a rewritten source keeps the old copy, and the incremental index equals a full read.
   ```
   with
   ```text
   # completed, a rewritten source keeps the old copy, the incremental index equals a full read, and a transcript past 2 GB grows.
   ```

   b) immediately after the line
   ```text
       Assert-That 'rewritten source keeps the old copy beside' ([IO.File]::ReadAllText($dst)-ceq"{`"rewritten`":true}`n"-and@(Get-ChildItem (Split-Path $dst) -Filter 'dst.replaced-*').Count-eq1)
   ```
   insert
   ```text
       # A transcript past 2 GB (2026-12-04 to 12-16: every pass failed on it). Sparse files: the length is real, the disk use is not.
       $big=Join-Path $t 'big.jsonl';$bigCopy=Join-Path $t 'a\big.jsonl';$past=[long][int]::MaxValue+9
       foreach($f in $big,$bigCopy){$s=[IO.File]::Create($f);try{$null=fsutil sparse setflag $f 2>&1;$s.SetLength($past);$s.Position=$past-1;$s.WriteByte(10)}finally{$s.Close()}}
       Write-Bytes $big "{`"n`":1}`n" -Append
       $copiedPast=try{Copy-Grown $big $bigCopy}catch{"$_"}
       Assert-That "a transcript past 2 GB still grows ($copiedPast)" ($copiedPast-is[bool]-and$copiedPast-and(Get-Item $bigCopy).Length-eq$past+8)
       $s=Open-Shared $big;try{$ends=try{Find-LineEnd $s $past}catch{"$_"}}finally{$s.Close()};$headPast=try{Get-HeadHash $big}catch{"$_"}
       Assert-That 'line end and head are read past 2 GB' ($ends-eq$past-and$headPast-match'^[0-9A-F]{64}$')
       $row=New-IndexRow 'claude' 'big';$long=$row.metaBytes-is[long];$row.metaBytes=$past;Update-Meta $row $bigCopy 'claude'
       Assert-That 'the index position stays a whole number past 2 GB' ($long-and$row.lines-eq1-and($row|ConvertTo-Json -Depth 3)-match"`"metaBytes`": $($past+8),")
       Assert-That 'every read size comes from Get-Chunk' ((Get-Chunk 1MB 5GB)-eq1MB-and(Get-Chunk 4096 7)-eq7-and[regex]::Matches([IO.File]::ReadAllText((Join-Path $PSScriptRoot 'Sync-Sessions.ps1')),'\[Math\]::Min\(').Count-eq1)
   ```

   The resulting file's Git blob is 41b9f366f14293463217c61b234afa2b86ca05d0.

16. Check whether `records/README.md` contains `| WS-054/ | records | Summary of WS-054 save state read only folders | agents, the owner | 2026-12-16 |`; if so record Already Applied when its Git blob is f518f6586ae069249837431eb2bad2829d5e2ae0, and otherwise stop and report. Otherwise make exactly these 4 edits (land this exact frozen WS-055 candidate output), each matched once, and change nothing else:

   a) immediately after the line
   ```text
   | WS-053/ | records | Summary of WS-053 handoff retirement and recovery move | agents, the owner | 2026-11-28 |
   ```
   insert
   ```text
   | WS-054/ | records | Summary of WS-054 save state read only folders | agents, the owner | 2026-12-16 |
   ```

   b) replace the lines
   ```text
   | --- | --- | --- | --- | --- |
   | 2026-11-25T21:23:16Z | new | - | records/WS-044 | WS-050 WS-044 summary |
   ```
   with
   ```text
   | --- | --- | --- | --- | --- |
   ```

   c) immediately after the line
   ```text
   | 2026-11-28T17:35:27Z | new | - | records/WS-053 | WS-054 WS-053 summary |
   ```
   insert
   ```text
   | 2026-12-16T12:52:50Z | new | - | records/WS-054 | WS-055 WS-054 summary |
   ```

   d) immediately after the line
   ```text
   - [WS-053/README.md](WS-053/README.md)
   ```
   insert
   ```text
   - [WS-054/README.md](WS-054/README.md)
   ```

   The resulting file's Git blob is f518f6586ae069249837431eb2bad2829d5e2ae0.

17. Check whether `records/WS-054/README.md` contains `Purpose: Summary of WS-054 save state read only folders. Kind: records. Lifetime: permanent.`; if so record Already Applied when its Git blob is e3c8b7b49758cf84f4f41e9f8668d939b6a7aab7, and otherwise stop and report. Otherwise create this file with exactly the following UTF-8 content and one final newline (land this exact frozen WS-055 candidate output), and change nothing else:

   ```text
   # WS-054

   Purpose: Summary of WS-054 save state read only folders. Kind: records. Lifetime: permanent.
   Reader: agents, the owner.
   Rules: one summary; evidence stays in data/records.

   <!-- organize:contents (generated by lib/Organize.ps1 -Refresh; do not edit) -->
   | Name | Kind | Purpose | Reader | Updated |
   | --- | --- | --- | --- | --- |
   <!-- /organize:contents -->

   <!-- organize:changes (last 10 rows of docs/history/LOG.tsv for this folder; generated) -->
   | UTC | Action | From | To | Reason |
   | --- | --- | --- | --- | --- |
   | 2026-12-16T12:52:50Z | new | - | records/WS-054 | WS-055 WS-054 summary |
   <!-- /organize:changes -->

   # WS-054 save state read only folders

   Summary of a finished workstream (DEC-11), written in WS-055 by data/records/WS-055/summaries.ps1 from the change
   file, its receipts and the records in data/records/WS-054/; it changes no evidence. Paths that begin with data/ are in
   the data root, which is backed up and not published.
   Evidence: data/records/WS-054/.

   ## Result

   - Change file: changes/WS-054-save-state-read-only-folders.md, SHA256 1C1A18F65E5F5F8B100CBCCC0C88A2EA7B6DE4AFD17A7D52B60A22E1BBA5E91F
   - Status: Complete
   - Verdict: Confirmed Complete
   - Reviewed Fingerprint: 6A688F3DEA5685157719A3865AECEE2B30E70659AB1C7ADE527027C80BB5EC07
   - Reviewed Receipt: 1093EECF2887D238D7EBAD08D07E3BD4268B87BE113EF0652DA0AE0994E9B623
   - Complete commit: de057f8 WS-054: Original Complete with own native receipt

   ## Receipt

   The original own Finish receipt, `data/records/WS-054/receipts/original-own-finish-receipt.json`, SHA256 E250720A060FB55B42BA059DAEDF6FB7A2D98222DED73BF026301C5AA7F13F16; its digest equals the Reviewed
   Receipt above. Copied from `C:\Users\My Lab\Documents\GitHub\ORVION-Workbench-temporary\sb\W54\runtime\original\own-finish-receipt.json`. The sandbox receipt, `data/records/WS-054/receipts/sandbox-own-finish-receipt.json`, SHA256 028B2E37BD15BB53BEB2C765C2F523592584CC41CEA501B5518A5C7F0476A6E2,
   equals the Sandbox Receipt SHA256 of the change file. Run-start host and other-product names masked (D119):

   ~~~json
   {
     "schema": 2,
     "root": "C:\\Users\\My Lab\\Documents\\GitHub\\ORVION-Workbench",
     "contract": "changes/WS-054-save-state-read-only-folders.md",
     "finishHead": "46c12a4809acb1ba1123cdd79c539d0b90b2fcac",
     "fingerprint": "6A688F3DEA5685157719A3865AECEE2B30E70659AB1C7ADE527027C80BB5EC07",
     "profiles": [
       "CONTROL",
       "REPOSITORY"
     ],
     "evaluator": "e0bf56b4f3dd2f444120bcb96af24f1538b314ea",
     "runLog": "C:\\Users\\My Lab\\Documents\\GitHub\\ORVION-Workbench-temporary\\sb\\W54\\runtime\\original\\finish.log",
     "runStart": "[2026-11-28 21:30:44] START pid=19000 host=[masked] pwsh=7.6.8 cpus=8 head=46c12a4 concurrent=Sync-Sessions.ps1,[masked],[masked],[masked],[masked],[masked],[masked],[masked],[masked],Run-Stage.ps1,Invoke-ContractLifecycle.ps1,Watch-Host.ps1 | & pwsh -NoProfile -File 'C:\\Users\\My Lab\\Documents\\GitHub\\ORVION-Workbench\\lib\\Workbench.ps1' -Root 'C:\\Users\\My Lab\\Documents\\GitHub\\ORVION-Workbench' -Finish -Actionlint 'C:\\Users\\My Lab\\Documents\\GitHub\\ORVION-Workbench-temporary\\tools\\actionlint.exe'",
     "result": "READY",
     "draftSHA256": "FAAD92C169E41AE82E46EC47E4F355D4DA5EC7B62F891098BD2EBDF73A5B99D6",
     "recipe": "BA1D090B39BE77383334275EB1E785857FF287809B6E31414408F20006369D78",
     "role": "ORIGINAL",
     "proof": "D7EB7DDFA4DF81F54283726730A8B46E6378560B10A49EB8F78BF1942683463D",
     "digest": "1093EECF2887D238D7EBAD08D07E3BD4268B87BE113EF0652DA0AE0994E9B623"
   }
   ~~~

   ## Versions

   | Version | Id | Role and author | SHA256 | Draft check | Chosen |
   | --- | --- | --- | --- | --- | --- |
   | V1 | WS054-V1-CLAUDE-ROUTINE-DESIGN-20261128-01 | CLAUDE ROUTINE DESIGN | 33A38A84BE476E779CEE465049269EEAEADCC3F53D9FC0D323B65DD6FD71D0FD | PASS | no: V3 is the Approved Draft (DEC-13) |
   | V2 | WS054-V2-CLAUDE-ROUTINE-ADVERSARIAL-20261128-01 | CLAUDE ROUTINE ADVERSARIAL | BE48AA3C958B52A06A625B4DED8921D8F84DA71EFD619081AA9A93C5C0ABBE37 | PASS | no: V3 is the Approved Draft (DEC-13) |
   | V3 | WS054-V3-CLAUDE-ROUTINE-REFRESH-20261128-01 | CLAUDE ROUTINE REFRESH | FAAD92C169E41AE82E46EC47E4F355D4DA5EC7B62F891098BD2EBDF73A5B99D6 | PASS | yes: the Approved Draft |

   ## Failed, refused, superseded and stopped attempts (0)

   None recorded.

   ## Cited files (18)

   | File | SHA256 |
   | --- | --- |
   | data/records/WS-054/receipts/original-own-finish-receipt.json | E250720A060FB55B42BA059DAEDF6FB7A2D98222DED73BF026301C5AA7F13F16 |
   | data/records/WS-054/receipts/sandbox-own-finish-receipt.json | 028B2E37BD15BB53BEB2C765C2F523592584CC41CEA501B5518A5C7F0476A6E2 |
   | data/records/WS-054/assurance/V1/DRAFT.md | 33A38A84BE476E779CEE465049269EEAEADCC3F53D9FC0D323B65DD6FD71D0FD |
   | data/records/WS-054/assurance/V2/DRAFT.md | BE48AA3C958B52A06A625B4DED8921D8F84DA71EFD619081AA9A93C5C0ABBE37 |
   | data/records/WS-054/assurance/V3/DRAFT.md | FAAD92C169E41AE82E46EC47E4F355D4DA5EC7B62F891098BD2EBDF73A5B99D6 |
   | data/records/WS-054/gate/GATE1-WS054-ORIGINAL-DELEGATED.md | D9840FB3F6845B39EBD5056A09A4B49CD2E88AA3084C8F9C3209664EB1D357AC |
   | data/records/WS-054/candidate.patch | 25A750C1C26D6F1AEAB0215100CA76CC2A8053841C331CF826493C26108A9E58 |
   | data/records/WS-054/candidate2.patch | 6B1B34A17463F420AFC9999381AC96D97E428B1075E6125D392D2CD6059EB80A |
   | data/records/WS-054/CONTRACT.md | 88CA9E9111FA01F3A92B0226E29AB9C5AD1C22EE3C8F6AB9956D49BFB5DEAD36 |
   | data/records/WS-054/lifecycle-original.txt | C12434667C056C8C21B8641704216454F74741336C0AC7922BD8C4A3310D768E |
   | data/records/WS-054/lifecycle-sandbox.txt | EEA33C7C878BB57D00D525A2BB3B7D2F4EE7BB9BEDBD1667251012F76F29BFC7 |
   | data/records/WS-054/Make-Candidate.ps1 | C8AF287D8967886F9792D58B3238AA7928952D70ECD2498B80EE8F7FD818AAFA |
   | data/records/WS-054/manifest.json | 42BA97AAD332739277A25DB6E706945DD434C8104FE28499024E47DD6904CA8D |
   | data/records/WS-054/Preflight.ps1 | AD2DD1D1A46E82A2B511036CAABF93CC62F038C5177D2CF4B7585B9871908D87 |
   | data/records/WS-054/Run-Stage.ps1 | 775A32675A46464ADB47AC5D27314AB01580C5B648B41BC90462936458CC6709 |
   | data/records/WS-054/summaries.ps1 | F3072BAE0E964B90AC9AB26F07358702202D0D0500A1BF1CB14D0998C4FC8A81 |
   | data/records/WS-054/owner-words/owner-2026-11-28-constitution-approves-and-answered-twice.txt | 56BADB78BA3E201BCF15106315263F7D44F787A237447E533A4F98C3A86434B2 |
   | data/records/WS-054/owner-words/owner-2026-11-28-fix-must-fix-first-and-save-research.txt | 5E65BFDA2D1F4106E77060D9E06EDF4B75362745835AFEB737ED776397287656 |
   ```

   The resulting file's Git blob is e3c8b7b49758cf84f4f41e9f8668d939b6a7aab7.

## Acceptance Criteria

- [x] Output `.claude/settings.json` equals its declared resulting Git blob. check: blob:.claude/settings.json=185b768eb1b0f3608e3e7a2c97aec71cd07845af
- [x] Output `changes/README.md` equals its declared resulting Git blob. check: blob:changes/README.md=8f4cb57556a651a78e2de575df55f5bb3071e770
- [x] Output `docs/history/LOG.tsv` equals its declared resulting Git blob. check: blob:docs/history/LOG.tsv=c88622733621f95bc827f056546a7835dbd011d4
- [x] Output `docs/RUNBOOK.md` equals its declared resulting Git blob. check: blob:docs/RUNBOOK.md=14510b6f79ab95530ea5e93a955928b37e3b2d91
- [x] Output `lib/Invoke-ContractStage.ps1` equals its declared resulting Git blob. check: blob:lib/Invoke-ContractStage.ps1=648a869f006b8709a79092ae60202c1975487849
- [x] Output `lib/Invoke-DraftRehearsal.ps1` equals its declared resulting Git blob. check: blob:lib/Invoke-DraftRehearsal.ps1=f0c0aad3bde99d00ece4cd6c1c2ab2fbdadb3385
- [x] Output `lib/Invoke-DraftSteps.ps1` equals its declared resulting Git blob. check: blob:lib/Invoke-DraftSteps.ps1=f666edf7c66393cb1318086b18e81a28ed500107
- [x] Output `lib/lifecycle.ps1` equals its declared resulting Git blob. check: blob:lib/lifecycle.ps1=50b8439beae283056a9dfe27d7bfee9581555b85
- [x] Output `lib/Pulse.ps1` equals its declared resulting Git blob. check: blob:lib/Pulse.ps1=dbbfabe5d582c7e07faa1cbce43e968f9d3a328a
- [x] Output `lib/Sync-Sessions.ps1` equals its declared resulting Git blob. check: blob:lib/Sync-Sessions.ps1=417373657d17ee8cd1bbcaed7f234c28efa5c809
- [x] Output `lib/test-draft-steps.ps1` equals its declared resulting Git blob. check: blob:lib/test-draft-steps.ps1=b514c4230cfa9553745be99adf77306ec3cd827b
- [x] Output `lib/test-lifecycle-failclosed.ps1` equals its declared resulting Git blob. check: blob:lib/test-lifecycle-failclosed.ps1=7f8f8056a72802a70ee29445c1500b95cad90fae
- [x] Output `lib/test-native-stage.ps1` equals its declared resulting Git blob. check: blob:lib/test-native-stage.ps1=5f78c974ef5a64a9abc5056592a48fdd259fa28e
- [x] Output `lib/test-pulse.ps1` equals its declared resulting Git blob. check: blob:lib/test-pulse.ps1=bc8d078e12892f2adcc25f2fa5e7143e2a961df9
- [x] Output `lib/test-sync-sessions-append.ps1` equals its declared resulting Git blob. check: blob:lib/test-sync-sessions-append.ps1=41b9f366f14293463217c61b234afa2b86ca05d0
- [x] Output `records/README.md` equals its declared resulting Git blob. check: blob:records/README.md=f518f6586ae069249837431eb2bad2829d5e2ae0
- [x] Output `records/WS-054/README.md` equals its declared resulting Git blob. check: blob:records/WS-054/README.md=e3c8b7b49758cf84f4f41e9f8668d939b6a7aab7
- [x] RESUME routing equals the baseline after native pointer normalization only. check: normalized-resume:RESUME.md=02B311D60DE22D03224E0B64BA88124E5C7731FB4DC49BC67E8A05E22875B010
- [x] AC-01 Behaviour: lib/lifecycle.ps1 (7/0) only adds Get-InfeasibleCriteria, which returns each Acceptance Criteria blob pin of _ORVION_CANONICAL/manifest.md or ai-map.json and nothing else; lib/Invoke-DraftRehearsal.ps1 (1/0) and the approve and review stages of lib/Invoke-ContractStage.ps1 (16/2) refuse such a Draft as CRITERION_NEVER_HOLDS_AT_COMPLETE, the rehearsal before it clones and approval before it allocates; the review stage refuses to write a verdict while a printed criterion fails at HEAD (CRITERION_FAILS_AT_REVIEW), reads the file as UTF-8 whatever the console code page says, and refuses when it cannot be read (CRITERION_UNREADABLE_AT_REVIEW); a Delete step is logged as a deletion after its baseline blob and its path is proven absent. lib/Invoke-DraftSteps.ps1 (15/2) refuses an added line with a character that the target repository's scripts/check_agent_continuity.ps1 prohibits (DRAFT_PROHIBITED_CHARACTER), fails closed when that gate exists but its class cannot be read, skips a repository without that gate, and counts an anchor with the file's final newline as the applier does. lib/Sync-Sessions.ps1 (9/8) takes every read size from Get-Chunk, whose parameters are 64-bit, and keeps every other rule of the archive, so a transcript past 2 GB grows, hashes and indexes like a smaller one; lib/Pulse.ps1 (3/1) adds to its archiver line the count and last time of the failures in work/sync-errors.log when that file is not empty, and nothing otherwise. .claude/settings.json (1/1) changes only the Stop hook question and still parses; docs/RUNBOOK.md (3/0) only adds the section 9 lines on stopping the local stack. The second apply reports every step Already Applied. RESUME.md has no step.
- [x] AC-02 Summary and tests: records/WS-054/README.md (96/0) is the WS-054 summary holding its Organize header, and records/README.md (3/1) and docs/history/LOG.tsv (1/0) hold exactly the Files line and LOG row Organize -New and -Refresh write for it under WS-055, no earlier row changed; no summary holds the owner's e-mail, the computer name or an unmasked run-start host. lib/test-lifecycle-failclosed.ps1 (12/0), lib/test-draft-steps.ps1 (22/0), lib/test-native-stage.ps1 (20/4), lib/test-sync-sessions-append.ps1 (12/1) and lib/test-pulse.ps1 (4/0) add the cases of these behaviours and the fixture parts they need; no existing check is removed or weakened. Six production mutants on the replay must each make its owning test fail at the named case, and the Draft check must kill each and restore the bytes: PINREGEX (lib/lifecycle.ps1 finds no pin; test-lifecycle-failclosed "T5 a manifest blob pin is refused"), REHEARSALPIN (the rehearsal does not refuse; test-lifecycle-failclosed "T5 the rehearsal refuses the pin before it clones"), CHARACTERS (the generator accepts the character; test-draft-steps "characters gate f.txt"), REVIEWVERDICT (the review stage writes the verdict; test-native-stage "a Confirmed verdict never stands over a criterion that fails at HEAD"), ARCHIVE2GB (Get-Chunk without its 64-bit parameters; test-sync-sessions-append "a transcript past 2 GB still grows"), PULSEFAILING (the session start hides the failures; test-pulse "logged archiver failures are shown with their count"). test-lifecycle-failclosed, test-draft-steps, test-native-stage, test-sync-sessions-append, test-pulse and test-markdown-consistency pass on the replay. Organize -Check -Quick on the replay with this contract in place (temporary and data roots isolated and absent) prints no NO_SUMMARY finding, also with this contract marked Complete; with it marked Complete and records/WS-054/README.md removed it prints exactly NO_SUMMARY workbench:records/WS-054; the removed bytes come back.
- [x] AC-03 Organizer: changes/README.md (1/0) is what lib/Organize.ps1 -Refresh writes: it holds the WS-055 row, and a refresh of the replay with this contract in place changes no organizer. The replay's test and hazard schedule equals the baseline's.
- [x] AC-04 Secrets and privacy: gitleaks on the exact candidate range reports no finding in the 17 outputs; on this contract every finding, if any, is a Git object ID or SHA256 digest that the Draft pins or the native lifecycle writes into its Execution Log, each listed; no changed file holds more of the masked values (the computer name, a marketing tunnel script name) or of the owner's e-mail than its baseline blob, where lib/Invoke-DraftRehearsal.ps1 already publishes that e-mail as the ORVION Git identity on a line this contract does not change; this contract holds none of them.
- [x] AC-05 Native completion, for the current role only: qualify the actual V4 (third pass slot, the one corrective version of the frozen V3) with immutable V1 and V2 identities, allocate and approve natively for this role and root, apply every step (every output to its declared blob, RESUME.md only through the native pointer), one watched Finish under DEC-23 and DEC-24 with one row per run in data/records/WS-033/measurements.tsv (failures too), and a live review of its own receipt and criteria; the scope profiles run the owning tests of every changed file. Original additionally needs the exact successful sandbox proof and its own approval. Never rerun a Finish that has operation.json: the frozen V3's failed sandbox Finish (sb\W55, WB_REQUIRED_HUNT_FAILED before any test) is evidence only. Before the sandbox Finish the archiver's log is acknowledged by its SHA256 and Hunt -Quick on the real data root reports 0 bugs. From each Finish launch to END: no Events -Add, Save-State or edit in a protected root, and Docker off.
- [x] AC-06 Boundary: the seven legacy folders, the vault step3 folder and the restore staging equal their record in data/records/WS-055/evidence/protected-before.json, captured before the sandbox Finish and again after Original Complete with data/records/WS-038/Capture-Protected.ps1; lib/Test-WorkbenchChange.ps1, lib/Workbench.ps1, lib/Invoke-ContractLifecycle.ps1 and lib/apply-draft-steps.ps1 are unchanged and both roles ran the baseline tools of de057f8; no tracked file is deleted; CRM, ORVION and their trusted copies keep their HEAD and files (the lifecycle's protected-root compare); no Supabase project is touched; no Codex, subagent, RAM, power setting, environment variable or scheduled task change; no push before both roles are Complete.

## Review Gate

- [x] Inspect the live subject, this role's fresh receipt, timing and watching evidence, and every criterion above, with attempts, deviations and gaps kept visible. No prototype result or earlier receipt substitutes for this role's gate.
- [x] Review: one Claude-main self-review, labelled as such and never called independent. The Codex review (DEC-14) is recorded SKIPPED by the owner's decision of 2026-11-08 ~01:20 Cairo, never replaced or claimed (D120). At most one corrective version; a remaining material disagreement goes to the owner.
- [x] Retro (DEC-12): Claude main names what does not satisfy it, each item with a remedy and a check.

## Runtime Checkpoint

Resume Step: DONE
Blocker: None
Recovery Attempt: 0

## Execution Log

Append only. No approval, execution-root binding or receipt is claimed. At actual approval add exactly one Approved Draft, Approved SHA256, Owner Evidence, Owner Evidence SHA256 and Execution Root line using actual immutable identities. Owner evidence must name the approved digest and execution root. For original execution append exactly one Sandbox Receipt and Sandbox Receipt SHA256 for the matching successful schema2 sandbox artifact. A delegated decision needs actual live owner delegation and is labelled delegated. Never invent human confirmation or approval.
Approved Draft: C:\Users\My Lab\Documents\GitHub\ORVION-Workbench\data\records\WS-055\assurance\V4\DRAFT.md
Approved SHA256: A47FECAFF872592B27E7C0D3213AEC39C29C8061D2A0DD958D143D21E4BCCEBB
Owner Evidence: C:\Users\My Lab\Documents\GitHub\ORVION-Workbench\data\records\WS-055\gate\GATE1-WS055-V4-ORIGINAL-DELEGATED.md
Owner Evidence SHA256: 24E897C2FC47980B9B89C36C9B28F7DBB8D5E5351F4884E169D23C51AF34F82A
Execution Root: C:\Users\My Lab\Documents\GitHub\ORVION-Workbench
Sandbox Receipt: C:\Users\My Lab\Documents\GitHub\ORVION-Workbench-temporary\sb\W55b\runtime\sandbox\own-finish-receipt.json
Sandbox Receipt SHA256: 58A67010E3E1793A35A074D4772A61C7CB3E06E2C1AFA117AF1B0D44BE1131DF
Original exact declared outputs (17 file steps) applied by accepted native Execute; fresh own Finish and Review/Complete remain required. Other protected roots unchanged. Controller: the baseline lib/Invoke-ContractLifecycle.ps1 of de057f8 (SHA256 B10AF598), unchanged by this contract and run in place by both roles, checked by Run-Stage before each stage; the judge and native Workbench.ps1 keep every authority.
Residual risks carried unchanged from the selected Draft Review Gate and data/records/WS-055/CONTRACT.md; Codex SKIPPED by owner decision 2026-11-08 ~01:20 Cairo (D120, frozen in data/records/WS-034/owner-words), not by unavailability. Controller: the baseline lib/Invoke-ContractLifecycle.ps1 of de057f8 (SHA256 B10AF598), unchanged by this contract and run in place by both roles, checked by Run-Stage before each stage; the judge and native Workbench.ps1 keep every authority. Release is a later stage (DEC-25), after Original Complete and the retro.

## Verification Notes

V4 preparation; authorship: Claude main, claude-opus-5-5, effort high, under DEC-12 and DEC-13, from the frozen uncommitted candidate in C:\Users\My Lab\Documents\GitHub\ORVION-Workbench-temporary\cx\W55-c4 (data/records/WS-055/Make-Candidate.ps1). Nothing in this Draft marks a criterion passed. No Gate, Finish, Review, Complete or release has run in this preparation. Draft-time proof is in claude-draft-check.json beside this Draft. The WS-054 summary's facts come from raw records (data/records/WS-055/summaries.ps1). After Complete, outside this contract: the release under DEC-25 on the DELEGATED record, only when every gate passed and Claude main's retro is satisfied; the protected state is compared with its record from before; the four events of CONTRACT.md section 7 are closed with this contract as evidence, and the next CRM Draft is the first real use of the refusals (a HYPOTHESIS until then).
Verdict: Confirmed Complete
Reviewed Fingerprint: 49AE754CCD6194EFF85D0A534C697457999AFD272684EA742666A969AF773D7F
Reviewed Receipt: FD8A2D9B87EF8F7435557FFB021D94F927D0396A07A44D83535ED77378C2A5D2
Live ORIGINAL-role review: runtime/original/criterion-review.json. Own Finish 32 ordered suites, runner/watcher/host 0/0/0, real journal unchanged. Review: ONE Claude-main SELF-REVIEW, not independent; Codex SKIPPED by owner decision 2026-11-08 ~01:20 Cairo (D120, frozen in data/records/WS-034/owner-words), not by unavailability. Exact completed sandbox proof BB0F57B2812119246BC37F12364106638E09436E8B2C1B0B5297D87D0354FDC0 bound. Not pushed; the one release (DEC-25) follows only on every gate passed and the retro, under the owner's request and AFK Mode (DELEGATED).

