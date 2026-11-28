# Workbench Change Request - WS-054

## Status

[ ] Draft
[ ] Approved
[x] In Progress
[ ] Complete
[ ] Cancelled

## Objective

Make Save-State replace the OneDrive vault continuity copy when OneDrive marks its folders read-only, and add the WS-053 summary, with the scope of data/records/WS-054/CONTRACT.md section 4. lib/Save-State.ps1 Remove-Copy clears ReadOnly on the copy's root folder and every subfolder as well as on its files before [IO.Directory]::Delete; lib/test-save-state.ps1 adds the readOnlyFolder case (an old copy whose folders are read-only is replaced) and its mutant. records/WS-053/README.md is the WS-053 summary with its Organize -New header, docs/history/LOG.tsv row and records/README.md lines, so NO_SUMMARY holds once WS-054 is Complete. changes/README.md gets the WS-054 row Organize -Refresh writes. Benefit (DEC-30: the owner can lose the machine without losing anything important): every save failed "Access denied" once OneDrive marked the old copy's folders read-only, so the off-machine copy of the live state went stale.

Tier: Routine under DEC-12 (it extends the 2026-11-07 read-only file fix in the same function to folders; no new permanent control and no change to authority, the lifecycle controller, security or the evaluator). One Claude Draft whose three passes are frozen as V1, V2 and V3; the owning test runs on the candidate with one causal mutant. Authority: the owner's live words of 2026-11-28 19:04 Cairo, "ok fix what is must fix frist ..." (data/records/WS-054/owner-words/owner-2026-11-28-fix-must-fix-first-and-save-research.txt, SHA256 5E65BFDA2D1F4106E77060D9E06EDF4B75362745835AFEB737ED776397287656), confirmed ~19:23 Cairo, "ok do whatever The constitution approve on" (data/records/WS-054/owner-words/owner-2026-11-28-constitution-approves-and-answered-twice.txt, SHA256 56BADB78BA3E201BCF15106315263F7D44F787A237447E533A4F98C3A86434B2); DEC-01, DEC-02, DEC-08, DEC-09, DEC-10, DEC-11, DEC-12, DEC-13, DEC-14, DEC-22, DEC-23, DEC-24, DEC-25, DEC-26, DEC-27, DEC-30, DEC-31 and DEC-33; for everything else, the owner's delegation that the constitution decides in the owner's absence (data/records/batch6/owner-words/owner-2026-11-21-constitution-decides-in-my-absence.txt, SHA256 DB34F67C2AF82D9A9751597247ABEEBD74B4BBB1CC6F47291D2572FE080EEAB0) and the live AFK Mode run instruction. Gate approvals are Claude main's under that delegation, labelled DELEGATED; no owner text is typed by an agent (DEC-02).

Number: WS-054. Intended contract: changes/WS-054-save-state-read-only-folders.md. It is allocated natively and is deliberately absent from Write Scope. Preparation leaves Active Workbench Contract: None.

Controller: WS-054 changes neither lib/Invoke-ContractLifecycle.ps1 nor lib/apply-draft-steps.ps1, so both roles run the baseline lib/Invoke-ContractLifecycle.ps1 and lib/apply-draft-steps.ps1 of c4aef29 with the accepted judge lib/Test-WorkbenchChange.ps1 (SHA256 4E1F00E159B82ECDFDD0F0C542A08B71D77BBFE4ABAAB4B6B1B8377587017FD1, unchanged). Native Workbench.ps1 and the pinned evaluator keep every authority; any stage that does not print its expected result stops the run.
## Baseline

c4aef29b9bd5ee2eafaa6a98a1a78f69e79e08fa

## Write Scope

- changes/README.md
- docs/history/LOG.tsv
- lib/Save-State.ps1
- lib/test-save-state.ps1
- records/README.md
- records/WS-053/README.md
- RESUME.md

## Out of Scope

Every path outside Write Scope apart from the native-allocated contract and native pointer transitions. In particular: any deletion of a tracked file; RESUME.md apart from the native pointer transitions; lib/apply-draft-steps.ps1, lib/Invoke-ContractLifecycle.ps1, lib/Test-WorkbenchChange.ps1, lib/Workbench.ps1, lib/Invoke-DraftSteps.ps1 and every other lib/ file, test and hook not in Write Scope; every other function and case of the changed lib/ files; .claude/settings.json; docs/ apart from the one LOG.tsv row; every other row and line of changes/README.md and records/README.md; every other records/ file; every earlier LOG.tsv row; past changes/WS-0xx files; the root work/ folder; the owner's profile (%USERPROFILE%\.claude and %LOCALAPPDATA%\usage) and the agent memory; data/ (untracked); the seven legacy folders, Owner-Tools, the vault and every package (a real Save-State after Complete is outside this contract); any OneDrive file other than Save-State's own vault copy; any CRM or ORVION change (DEC-08); any Supabase project, Primary or Founder Secondary; credentials, real sessions or events (DEC-09); Codex, subagents, RAM, power, environment-variable or scheduled-task changes; FE-0 and Phase 8; any push or release before both roles are Complete (DEC-25).

## Draft Assurance

V1: WS054-V1-CLAUDE-ROUTINE-DESIGN-20261128-01 | 2026-11-28 | C:\Users\My Lab\Documents\GitHub\ORVION-Workbench\data\records\WS-054\assurance\V1\DRAFT.md | 33A38A84BE476E779CEE465049269EEAEADCC3F53D9FC0D323B65DD6FD71D0FD
V2: WS054-V2-CLAUDE-ROUTINE-ADVERSARIAL-20261128-01 | 2026-11-28 | C:\Users\My Lab\Documents\GitHub\ORVION-Workbench\data\records\WS-054\assurance\V2\DRAFT.md | BE48AA3C958B52A06A625B4DED8921D8F84DA71EFD619081AA9A93C5C0ABBE37
V3: WS054-V3-CLAUDE-ROUTINE-REFRESH-20261128-01 | 2026-11-28 | C:\Users\My Lab\Documents\GitHub\ORVION-Workbench\data\records\WS-054\assurance\V3\DRAFT.md | SELECTED
Selected Version: V3

Routine tier (DEC-12): one Claude Draft whose three passes are one line each, frozen as the evaluator's three snapshots; author Claude main, claude-opus-5-5; no Codex (not part of the Routine tier; also skipped by the owner, D120) and nothing here is independent.
V1 pass 1, design: the scope of data/records/WS-054/CONTRACT.md section 4 from the frozen candidate cx\W54-c2 (built by data/records/WS-054/Make-Candidate.ps1 from candidate2.patch at baseline c4aef29), whose owning tests passed before V1: test-save-state 76 assertions and test-markdown-consistency 162 assertions (data/records/WS-054/evidence/c2-test-save-state.log, c2-test-markdown-consistency.log); the READONLYFOLDER mutant failed test-save-state at readOnlyFolder on the probe.
V2 pass 2, adversarial: V1's check PASS (data/records/WS-054/evidence/w54-check-V1.log; V1/claude-draft-check.json SHA256 41CF09562E11ED7FFA6FE3CB33D608CA0620027C1FCFC2015CE996133D8045D5: tree 38ed4b17 equal, every text check true, gitleaks 0, masked 0/0, both owning tests exit 0, READONLYFOLDER killed and restored, hazards 0/74, test-save-state in the schedule); attacks: a read-only root folder is cleared too (Get-Item on the root), only the ReadOnly bit is removed (-bxor after -band), files keep the earlier fix, and no other Save-State line changes (exactLinesOk); no content change needed, recorded as such (DEC-13: differences are never manufactured).
V3 pass 3, evidence refresh: V2's check PASS on the replay (data/records/WS-054/evidence/w54-check-V2.log; V2/claude-draft-check.json SHA256 F941C980D8997ABC4A9109B31A25360299B5FB28FEEBC779CA26ACE2A52836AC; the same tree, so the V1 test and mutant results are reused; hazards 0; gitleaks 0); live on 2026-11-28 origin/main and the Original HEAD are c4aef29b9bd5ee2eafaa6a98a1a78f69e79e08fa with 0 uncommitted paths, the lifecycle tools and the judge at their baseline hashes, host 7.6.8, git 2.56.1.windows.1, and DEC-33 rule 8 as in force; no content change; selected.

## Execution Context

Original Root: C:\Users\My Lab\Documents\GitHub\ORVION-Workbench
Sandbox Parent: C:\Users\My Lab\Documents\GitHub\ORVION-Workbench-temporary\sb\W54\sb
Tests Root: C:\Users\My Lab\Documents\GitHub\ORVION-Workbench-temporary\sb\W54\t
Temp Root: C:\Users\My Lab\Documents\GitHub\ORVION-Workbench-temporary\sb\W54\tmp
Runtime Root: C:\Users\My Lab\Documents\GitHub\ORVION-Workbench-temporary\sb\W54\runtime
PowerShell Version: 7.6.8
Git Version: git version 2.56.1.windows.1
Minimum Physical GB: 0.001
Minimum Commit GB: 0.001

## Implementation Steps

Apply the literal file steps with the accepted baseline lib/apply-draft-steps.ps1 -Draft <this immutable Draft> -Root <admitted checkout>; the values are the actual admitted absolute paths, never the authoring clone. Steps run in printed order. Every payload is inline, so replay needs no source file. The Execution Context floors carry the owner's removal of every RAM minimum (2026-11-07): the evaluator accepts any value above 0, so 0.001 GB stands for none. PowerShell 7.6.8 is the portable host in ORVION-Workbench-temporary\tools\pwsh-portable-7.6.8, which WS-034 and WS-040 to WS-053 ran; git 2.56.1 is the live machine version. RESUME.md has no step: it is in Write Scope only for the native pointer transitions, and the normalized-resume criterion below pins its route equal to the baseline across Approval and Complete.

1. Check whether `changes/README.md` contains `| WS-054-save-state-read-only-folders.md | contracts | Workbench Change Request - WS-054 | - | - |`; if so record Already Applied when its Git blob is e1976209c7860528e9874e22479fcef963ab79ce, and otherwise stop and report. Otherwise make exactly this one edit (land this exact frozen WS-054 candidate output), each matched once, and change nothing else:

   a) immediately after the line
   ```text
   | WS-053-handoff-retirement-and-recovery-move.md | contracts | Workbench Change Request - WS-053 | - | - |
   ```
   insert
   ```text
   | WS-054-save-state-read-only-folders.md | contracts | Workbench Change Request - WS-054 | - | - |
   ```

   The resulting file's Git blob is e1976209c7860528e9874e22479fcef963ab79ce.

2. Check whether `docs/history/LOG.tsv` contains `2026-11-28T17:35:27Z	new	workbench	-	records/WS-053	WS-054	WS-054 WS-053 summary	CE4312748D9C505CFBE368607C27FF8623D6BE60A003807AE30794E6EFB2B28F`; if so record Already Applied when its Git blob is 0a455e00e9d9787f1279aec4cecf42237a2e33cc, and otherwise stop and report. Otherwise make exactly this one edit (land this exact frozen WS-054 candidate output), each matched once, and change nothing else:

   a) immediately after the line
   ```text
   2026-11-28T08:03:13Z	new	workbench	-	records/WS-052	WS-053	WS-053 WS-052 summary	B0D99424139E6FF010C7E6DADE087238B69498E6B646B1A9FBAE8256517FB043
   ```
   insert
   ```text
   2026-11-28T17:35:27Z	new	workbench	-	records/WS-053	WS-054	WS-054 WS-053 summary	CE4312748D9C505CFBE368607C27FF8623D6BE60A003807AE30794E6EFB2B28F
   ```

   The resulting file's Git blob is 0a455e00e9d9787f1279aec4cecf42237a2e33cc.

3. Check whether `lib/Save-State.ps1` contains `# Git object files copied from nested clones are read-only, and Directory.Delete refuses them (2026-11-07); OneDrive marks`; if so record Already Applied when its Git blob is d871ae582c78b54ff6c8d7a14b1ef9d3a06b967b, and otherwise stop and report. Otherwise make exactly this one edit (land this exact frozen WS-054 candidate output), each matched once, and change nothing else:

   a) replace the lines
   ```text
   # Git object files copied from nested clones are read-only, and Directory.Delete refuses them (2026-11-07).
   function Remove-Copy([string]$Path){Get-ChildItem -LiteralPath $Path -Recurse -Force -File|Where-Object IsReadOnly|ForEach-Object{$_.IsReadOnly=$false};[IO.Directory]::Delete($Path,$true)}
   ```
   with
   ```text
   # Git object files copied from nested clones are read-only, and Directory.Delete refuses them (2026-11-07); OneDrive marks
   # the vault's folders read-only too, which Directory.Delete also refuses (2026-11-28, WS-054).
   function Remove-Copy([string]$Path){Get-ChildItem -LiteralPath $Path -Recurse -Force -File|Where-Object IsReadOnly|ForEach-Object{$_.IsReadOnly=$false}
       @(Get-Item -LiteralPath $Path -Force)+@(Get-ChildItem -LiteralPath $Path -Recurse -Force -Directory)|Where-Object{$_.Attributes-band[IO.FileAttributes]::ReadOnly}|ForEach-Object{$_.Attributes=$_.Attributes-bxor[IO.FileAttributes]::ReadOnly}
       [IO.Directory]::Delete($Path,$true)}
   ```

   The resulting file's Git blob is d871ae582c78b54ff6c8d7a14b1ef9d3a06b967b.

4. Check whether `lib/test-save-state.ps1` contains `readOnlyFolder=@('',{$f=New-SaveFixture 'readonlyfolder';$null=Invoke-Save $f $first;$kept=Join-Path $f.Vault 'continuity'`; if so record Already Applied when its Git blob is 05d93c3e96b2ef3f7b6fd35117174509ff61ed19, and otherwise stop and report. Otherwise make exactly these 2 edits (land this exact frozen WS-054 candidate output), each matched once, and change nothing else:

   a) immediately after the line
   ```text
           Assert-Save ((@(Get-ChildItem -LiteralPath $f.Vault -Force).Name-join'|')-ceq'continuity') 'only continuity/ in the vault'})
   ```
   insert
   ```text
       readOnlyFolder=@('',{$f=New-SaveFixture 'readonlyfolder';$null=Invoke-Save $f $first;$kept=Join-Path $f.Vault 'continuity'
           $folders=@(Get-Item -LiteralPath $kept -Force)+@(Get-ChildItem -LiteralPath $kept -Recurse -Force -Directory);Assert-Save ($folders.Count-gt1) 'the continuity copy has a sub-folder'
           foreach($d in $folders){$d.Attributes=$d.Attributes-bor[IO.FileAttributes]::ReadOnly}
           try{$null=Invoke-Save $f @{Operation='op 2'}}finally{Get-ChildItem -LiteralPath $f.Vault -Recurse -Force -Directory|ForEach-Object{$_.Attributes=$_.Attributes-band-bnot[IO.FileAttributes]::ReadOnly}}
           Assert-Save ((@(Get-ChildItem -LiteralPath $f.Vault -Force).Name-join'|')-ceq'continuity') 'read-only folders in the old copy do not stop the next save'})
   ```

   b) immediately after the line
   ```text
               readOnlyCopy='$_.IsReadOnly=$false'
   ```
   insert
   ```text
               readOnlyFolder='$_.Attributes=$_.Attributes-bxor[IO.FileAttributes]::ReadOnly'
   ```

   The resulting file's Git blob is 05d93c3e96b2ef3f7b6fd35117174509ff61ed19.

5. Check whether `records/README.md` contains `| WS-053/ | records | Summary of WS-053 handoff retirement and recovery move | agents, the owner | 2026-11-28 |`; if so record Already Applied when its Git blob is 88afaab451bd037ce0b74f0716ab9f475d63fab0, and otherwise stop and report. Otherwise make exactly these 4 edits (land this exact frozen WS-054 candidate output), each matched once, and change nothing else:

   a) immediately after the line
   ```text
   | WS-052/ | records | Summary of WS-052 delete step and live state route | agents, the owner | 2026-11-28 |
   ```
   insert
   ```text
   | WS-053/ | records | Summary of WS-053 handoff retirement and recovery move | agents, the owner | 2026-11-28 |
   ```

   b) replace the lines
   ```text
   | --- | --- | --- | --- | --- |
   | 2026-11-25T21:23:15Z | new | - | records/WS-043 | WS-050 WS-043 summary |
   ```
   with
   ```text
   | --- | --- | --- | --- | --- |
   ```

   c) immediately after the line
   ```text
   | 2026-11-28T08:03:13Z | new | - | records/WS-052 | WS-053 WS-052 summary |
   ```
   insert
   ```text
   | 2026-11-28T17:35:27Z | new | - | records/WS-053 | WS-054 WS-053 summary |
   ```

   d) immediately after the line
   ```text
   - [WS-052/README.md](WS-052/README.md)
   ```
   insert
   ```text
   - [WS-053/README.md](WS-053/README.md)
   ```

   The resulting file's Git blob is 88afaab451bd037ce0b74f0716ab9f475d63fab0.

6. Check whether `records/WS-053/README.md` contains `Purpose: Summary of WS-053 handoff retirement and recovery move. Kind: records. Lifetime: permanent.`; if so record Already Applied when its Git blob is bfb492deff76a852cba7398387fbf0ca84e6c8cf, and otherwise stop and report. Otherwise create this file with exactly the following UTF-8 content and one final newline (land this exact frozen WS-054 candidate output), and change nothing else:

   ```text
   # WS-053

   Purpose: Summary of WS-053 handoff retirement and recovery move. Kind: records. Lifetime: permanent.
   Reader: agents, the owner.
   Rules: one summary; evidence stays in data/records.

   <!-- organize:contents (generated by lib/Organize.ps1 -Refresh; do not edit) -->
   | Name | Kind | Purpose | Reader | Updated |
   | --- | --- | --- | --- | --- |
   <!-- /organize:contents -->

   <!-- organize:changes (last 10 rows of docs/history/LOG.tsv for this folder; generated) -->
   | UTC | Action | From | To | Reason |
   | --- | --- | --- | --- | --- |
   | 2026-11-28T17:35:27Z | new | - | records/WS-053 | WS-054 WS-053 summary |
   <!-- /organize:changes -->

   # WS-053 handoff retirement and recovery move

   Summary of a finished workstream (DEC-11), written in WS-054 by data/records/WS-054/summaries.ps1 from the change
   file, its receipts and the records in data/records/WS-053/; it changes no evidence. Paths that begin with data/ are in
   the data root, which is backed up and not published.
   Evidence: data/records/WS-053/.

   ## Result

   - Change file: changes/WS-053-handoff-retirement-and-recovery-move.md, SHA256 A6834FC593415DC95705A2ECD5396E61782A27098B2CD8621577EA9228258755
   - Status: Complete
   - Verdict: Confirmed Complete
   - Reviewed Fingerprint: FD98D93526FCEFDA0520EE564C11EEF58BD9153B8A41ADFC5EB24A41F786F675
   - Reviewed Receipt: B90BD4C17D9A1AEE8FAA4FE155C474FBCE1A3B1B10CA68047B5543392BCDDB7A
   - Complete commit: c4aef29 WS-053: Original Complete with own native receipt

   ## Receipt

   The original own Finish receipt, `data/records/WS-053/receipts/original-own-finish-receipt.json`, SHA256 2F562008C6B6749D71946FAF255CE7CD3E80E5EF69375A591F411DFE977E4FA4; its digest equals the Reviewed
   Receipt above. Copied from `C:\Users\My Lab\Documents\GitHub\ORVION-Workbench-temporary\sb\W53\runtime\original\own-finish-receipt.json`. The sandbox receipt, `data/records/WS-053/receipts/sandbox-own-finish-receipt.json`, SHA256 3869136AA8E60C7C36B75A01E89E9E9B8B25B93D55FAD60F5EFC04091A785788,
   equals the Sandbox Receipt SHA256 of the change file. Run-start host and other-product names masked (D119):

   ~~~json
   {
     "schema": 2,
     "root": "C:\\Users\\My Lab\\Documents\\GitHub\\ORVION-Workbench",
     "contract": "changes/WS-053-handoff-retirement-and-recovery-move.md",
     "finishHead": "07fd5656a11e9d1e8fb03b8d1ff874d144c48e33",
     "fingerprint": "FD98D93526FCEFDA0520EE564C11EEF58BD9153B8A41ADFC5EB24A41F786F675",
     "profiles": [
       "CONTROL",
       "RECOVERY",
       "REPOSITORY"
     ],
     "evaluator": "e0bf56b4f3dd2f444120bcb96af24f1538b314ea",
     "runLog": "C:\\Users\\My Lab\\Documents\\GitHub\\ORVION-Workbench-temporary\\sb\\W53\\runtime\\original\\finish.log",
     "runStart": "[2026-11-28 15:32:41] START pid=1004 host=[masked] pwsh=7.6.8 cpus=8 head=07fd565 concurrent=Sync-Sessions.ps1,[masked],[masked],[masked],[masked],[masked],[masked],[masked],[masked],Run-Stage.ps1,Invoke-ContractLifecycle.ps1,Watch-Host.ps1 | & pwsh -NoProfile -File 'C:\\Users\\My Lab\\Documents\\GitHub\\ORVION-Workbench\\lib\\Workbench.ps1' -Root 'C:\\Users\\My Lab\\Documents\\GitHub\\ORVION-Workbench' -Finish -Actionlint 'C:\\Users\\My Lab\\Documents\\GitHub\\ORVION-Workbench-temporary\\tools\\actionlint.exe'",
     "result": "READY",
     "draftSHA256": "E8E88438637F21BEBC0ABB64A88E18ACC3A5C7520B1EAE52F48B5707F52F840E",
     "recipe": "9B59668822D3333AE9D613E79B4AF96AE55404BB5B8665FD23FFFA1462FCAA51",
     "role": "ORIGINAL",
     "proof": "E51C1E6FB8D84591297B2C95E54173EDDBB5AAC533FC85641CC9649296C2BF86",
     "digest": "B90BD4C17D9A1AEE8FAA4FE155C474FBCE1A3B1B10CA68047B5543392BCDDB7A"
   }
   ~~~

   ## Versions

   | Version | Id | Role and author | SHA256 | Draft check | Chosen |
   | --- | --- | --- | --- | --- | --- |
   | V1 | WS053-V1-CLAUDE-SIGNIFICANT-DESIGN-20261128-01 | DESIGN by Claude main | 405B24E57E42FE861D4C1C319C4156F518589F27BC6DA30D78308D55E9C56815 | PASS | no: V3 is the Approved Draft (DEC-13) |
   | V2 | WS053-V2-CLAUDE-SIGNIFICANT-ADVERSARIAL-20261128-01 | ADVERSARIAL by Claude main | 7FC6492FCA4436778B0955D90108CC44A9A336C84111011F722C6536498173DD | PASS | no: V3 is the Approved Draft (DEC-13) |
   | V3 | WS053-V3-CLAUDE-REFRESH-20261128-01 | REFRESH by Claude main | E8E88438637F21BEBC0ABB64A88E18ACC3A5C7520B1EAE52F48B5707F52F840E | PASS | yes: the Approved Draft |

   ## Failed, refused, superseded and stopped attempts (1)

   - `data/records/WS-053/lifecycle-sandbox.txt:10`: sandbox begin failed (exit 1 after 1 s). the stages were passed as one argument and the controller's Stage set refused them before any stage ran (stated in data/records/WS-053/lifecycle-sandbox.txt:11)

   ## Cited files (19)

   | File | SHA256 |
   | --- | --- |
   | data/records/WS-053/receipts/original-own-finish-receipt.json | 2F562008C6B6749D71946FAF255CE7CD3E80E5EF69375A591F411DFE977E4FA4 |
   | data/records/WS-053/receipts/sandbox-own-finish-receipt.json | 3869136AA8E60C7C36B75A01E89E9E9B8B25B93D55FAD60F5EFC04091A785788 |
   | data/records/WS-053/assurance/V1/DRAFT.md | 405B24E57E42FE861D4C1C319C4156F518589F27BC6DA30D78308D55E9C56815 |
   | data/records/WS-053/assurance/V2/DRAFT.md | 7FC6492FCA4436778B0955D90108CC44A9A336C84111011F722C6536498173DD |
   | data/records/WS-053/assurance/V3/DRAFT.md | E8E88438637F21BEBC0ABB64A88E18ACC3A5C7520B1EAE52F48B5707F52F840E |
   | data/records/WS-053/gate/GATE1-WS053-ORIGINAL-DELEGATED.md | 1CF18470D949FFD468B0D402AEFEDE0B7DB0BAF67B752555BD91758EC7844F9D |
   | data/records/WS-053/candidate-c3.patch | 58011D4D47D854B3E4AD75CE757C9B1880F3EA1AE011CD20DB1100B7183969A4 |
   | data/records/WS-053/candidate.patch | 3D37393AB15C71E6235AD82DD69E7A169AD3B51CA2C07D1019B3294A539E46AA |
   | data/records/WS-053/CONTRACT.md | 66BEDAB9B26A6B9D2B2B3F013D337F8CBFC9F253432DBEFC0B42230822DE6060 |
   | data/records/WS-053/lifecycle-original.txt | 7AA4D3910676E0C45201FD542B4B807DC2B615B8AC8E9F353EAA67B465D0222A |
   | data/records/WS-053/lifecycle-sandbox.txt | FCB7EF8C036BC9AA57ED20E6EAFA0DEF0ECE4E510DC9744CF594BB42ED2A6F8B |
   | data/records/WS-053/Make-Candidate.ps1 | 8D28F367DD8406FB2AC3EBFE164BA9854DC232B0B53CEDD2DCA0C7E829D924D2 |
   | data/records/WS-053/manifest.json | A628755828E245020D4051D6B07034921C0EB0934DA155C8632280E63D1B19DD |
   | data/records/WS-053/mutants.ps1 | 8EFADE88A90E94208E6B6D3135AB5F5C645B08EF73ED1111A86B6DEA8DC347EA |
   | data/records/WS-053/Preflight.ps1 | AD2DD1D1A46E82A2B511036CAABF93CC62F038C5177D2CF4B7585B9871908D87 |
   | data/records/WS-053/Run-Stage.ps1 | BEB46E5DB0A0872C8467311F8F6E260B66538CD408D8A54F391F1AEAB96B70E7 |
   | data/records/WS-053/summaries.ps1 | B51A64BA450D1E969A48E226276B71B787F887AAA39A88D0C526DB9E18A80CB8 |
   | data/records/WS-053/owner-words/owner-2026-11-28-ws053-then-batch6-finish.txt | E91AA510A9410BDBF77A3652B2584C41E8F657E489C743F53266FD964065E59C |
   | data/records/WS-053/owner-words/owner-2026-11-28-yes-all-three-and-always-recommend.txt | 09B456909A085171A027A43724FDF1F4D72ACF4E9EE8A3C011BCD8D2A4EB81EB |
   ```

   The resulting file's Git blob is bfb492deff76a852cba7398387fbf0ca84e6c8cf.

## Acceptance Criteria

- [x] Output `changes/README.md` equals its declared resulting Git blob. check: blob:changes/README.md=e1976209c7860528e9874e22479fcef963ab79ce
- [x] Output `docs/history/LOG.tsv` equals its declared resulting Git blob. check: blob:docs/history/LOG.tsv=0a455e00e9d9787f1279aec4cecf42237a2e33cc
- [x] Output `lib/Save-State.ps1` equals its declared resulting Git blob. check: blob:lib/Save-State.ps1=d871ae582c78b54ff6c8d7a14b1ef9d3a06b967b
- [x] Output `lib/test-save-state.ps1` equals its declared resulting Git blob. check: blob:lib/test-save-state.ps1=05d93c3e96b2ef3f7b6fd35117174509ff61ed19
- [x] Output `records/README.md` equals its declared resulting Git blob. check: blob:records/README.md=88afaab451bd037ce0b74f0716ab9f475d63fab0
- [x] Output `records/WS-053/README.md` equals its declared resulting Git blob. check: blob:records/WS-053/README.md=bfb492deff76a852cba7398387fbf0ca84e6c8cf
- [x] RESUME routing equals the baseline after native pointer normalization only. check: normalized-resume:RESUME.md=02B311D60DE22D03224E0B64BA88124E5C7731FB4DC49BC67E8A05E22875B010
- [x] AC-01 Behaviour: lib/Save-State.ps1 (5/2) changes only Remove-Copy and its comment: before [IO.Directory]::Delete it clears ReadOnly on the copy's root folder and every subfolder as well as on its files, so an old vault continuity copy whose folders OneDrive marked read-only is replaced instead of failing "Access to the path ... is denied."; every other function and line of Save-State is unchanged. The second apply reports every step Already Applied. RESUME.md has no step.
- [x] AC-02 Summaries and tests: records/WS-053/README.md (98/0) is the WS-053 summary holding its Organize header, and records/README.md (3/1) and docs/history/LOG.tsv (1/0) hold exactly the Files line and LOG row Organize -New and -Refresh write for it under WS-054, no earlier row changed; no summary holds the owner's e-mail, the computer name or an unmasked run-start host. lib/test-save-state.ps1 (6/0) adds exactly the readOnlyFolder case and its readOnlyFolder mutant, and no existing check is removed or weakened. One production mutant on the replay must make its owning test fail at the named case, and the Draft check must kill it and restore the bytes: READONLYFOLDER (Remove-Copy leaves the folders read-only; test-save-state, first FAIL "readOnlyFolder expected '', observed 'Exception calling "Delete"'"). test-save-state and test-markdown-consistency pass on the replay. Organize -Check -Quick on the replay with this contract in place (temporary and data roots isolated and absent) prints no NO_SUMMARY finding, also with this contract marked Complete; with it marked Complete and records/WS-053/README.md removed it prints exactly NO_SUMMARY workbench:records/WS-053; the removed bytes come back.
- [x] AC-03 Organizer: changes/README.md (1/0) is what lib/Organize.ps1 -Refresh writes: it holds the WS-054 row, and a refresh of the replay with this contract in place changes no organizer. The replay's test and hazard schedule equals the baseline's.
- [x] AC-04 Secrets and privacy: gitleaks on the exact candidate range reports no finding in the 6 outputs; on this contract every finding, if any, is a Git object ID or SHA256 digest that the Draft pins or the native lifecycle writes into its Execution Log, each listed; neither masked value (the computer name, a marketing tunnel script name) nor the owner's e-mail is in any changed file or in this contract.
- [x] AC-05 Native completion, for the current role only: qualify the actual V3 with immutable V1 and V2 identities, allocate and approve natively for this role and root, apply every step (every output to its declared blob, RESUME.md only through the native pointer), one watched Finish under DEC-23 and DEC-24 with one row per run in data/records/WS-033/measurements.tsv (failures too), and a live review of its own receipt and criteria; the scope profiles run the owning tests of every changed file. Original additionally needs the exact successful sandbox proof and its own approval. Never rerun a Finish that has operation.json. From each Finish launch to END: no Events -Add, Save-State or edit in a protected root, and Docker off.
- [x] AC-06 Boundary: the seven legacy folders, the vault step3 folder and the restore staging equal their record in data/records/WS-054/evidence/protected-before.json, captured before the sandbox Finish and again after Original Complete with data/records/WS-038/Capture-Protected.ps1; lib/Test-WorkbenchChange.ps1, lib/Workbench.ps1, lib/Invoke-ContractLifecycle.ps1 and lib/apply-draft-steps.ps1 are unchanged and both roles ran the baseline tools of c4aef29; no tracked file is deleted; CRM, ORVION and their trusted copies keep their HEAD and files (the lifecycle's protected-root compare); no Supabase project is touched; no Codex, subagent, RAM, power setting, environment variable or scheduled task change; no push before both roles are Complete.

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
Approved Draft: C:\Users\My Lab\Documents\GitHub\ORVION-Workbench\data\records\WS-054\assurance\V3\DRAFT.md
Approved SHA256: FAAD92C169E41AE82E46EC47E4F355D4DA5EC7B62F891098BD2EBDF73A5B99D6
Owner Evidence: C:\Users\My Lab\Documents\GitHub\ORVION-Workbench\data\records\WS-054\gate\GATE1-WS054-ORIGINAL-DELEGATED.md
Owner Evidence SHA256: D9840FB3F6845B39EBD5056A09A4B49CD2E88AA3084C8F9C3209664EB1D357AC
Execution Root: C:\Users\My Lab\Documents\GitHub\ORVION-Workbench
Sandbox Receipt: C:\Users\My Lab\Documents\GitHub\ORVION-Workbench-temporary\sb\W54\runtime\sandbox\own-finish-receipt.json
Sandbox Receipt SHA256: 028B2E37BD15BB53BEB2C765C2F523592584CC41CEA501B5518A5C7F0476A6E2
Original exact declared outputs (6 file steps) applied by accepted native Execute; fresh own Finish and Review/Complete remain required. Other protected roots unchanged. Controller: the baseline lib/Invoke-ContractLifecycle.ps1 of c4aef29 (SHA256 B10AF598), unchanged by this contract and run in place by both roles, checked by Run-Stage before each stage; the judge and native Workbench.ps1 keep every authority.
Residual risks carried unchanged from the selected Draft Review Gate and data/records/WS-054/CONTRACT.md; Codex SKIPPED by owner decision 2026-11-08 ~01:20 Cairo (D120, frozen in data/records/WS-034/owner-words), not by unavailability. Controller: the baseline lib/Invoke-ContractLifecycle.ps1 of c4aef29 (SHA256 B10AF598), unchanged by this contract and run in place by both roles, checked by Run-Stage before each stage; the judge and native Workbench.ps1 keep every authority. Release is a later stage (DEC-25), after Original Complete and the retro.

## Verification Notes

V3 preparation; authorship: Claude main, claude-opus-5-5, effort high, under DEC-12 and DEC-13, from the frozen uncommitted candidate in C:\Users\My Lab\Documents\GitHub\ORVION-Workbench-temporary\cx\W54-c2 (data/records/WS-054/Make-Candidate.ps1). Nothing in this Draft marks a criterion passed. No Gate, Finish, Review, Complete or release has run in this preparation. Draft-time proof is in claude-draft-check.json beside this Draft. The WS-053 summary's facts come from raw records (data/records/WS-054/summaries.ps1). After Complete, outside this contract: the release under DEC-25 on the DELEGATED record, only when every gate passed and Claude main's retro is satisfied; the protected state is compared with its record from before; one real Save-State proves the vault copy is replaced on the machine (CONTRACT.md section 6).
Verdict: Confirmed Complete
Reviewed Fingerprint: 6A688F3DEA5685157719A3865AECEE2B30E70659AB1C7ADE527027C80BB5EC07
Reviewed Receipt: 1093EECF2887D238D7EBAD08D07E3BD4268B87BE113EF0652DA0AE0994E9B623
Live ORIGINAL-role review: runtime/original/criterion-review.json. Own Finish 32 ordered suites, runner/watcher/host 0/0/0, real journal unchanged. Review: ONE Claude-main SELF-REVIEW, not independent; Codex SKIPPED by owner decision 2026-11-08 ~01:20 Cairo (D120, frozen in data/records/WS-034/owner-words), not by unavailability. Exact completed sandbox proof D7EB7DDFA4DF81F54283726730A8B46E6378560B10A49EB8F78BF1942683463D bound. Not pushed; the one release (DEC-25) follows only on every gate passed and the retro, under the owner's request and AFK Mode (DELEGATED).

