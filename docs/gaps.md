# The 30 gaps in the review trial

We describe 29 of the 30 gaps. One Ratchet gap still awaits repair.

Each program had four reviews. Two used the [skill page as it stood during the trial](https://github.com/BackendCat/agent-skills/blob/dcb30f753f6aa1eac3fca26a332447a770768ce6/skills/auditing-seams-and-lifetime/SKILL.md) and two did without it.
[How the trial worked](trial.md) explains what the reviewers could see.

- **Named** means the page asked about this kind of mistake.
- **With** and **Without** count reviews that found both the cause and the loss. A partial finding earned half a point.
- Three readers scored each review. Where they differed, the count from the two who agreed comes before the slash. The third reader's count follows it.
- **Traps** were plausible but false claims. The lines below explain what actually happens.

Each section gives the version reviewed and the public release we checked on 26 December 2026. A newer one may be out by now.

- **Repaired** (13) means the program, example or script changed.
- **Warning** (15) means the guide now spells out the risk.
- **Use** (1) means only the user can decide what must work.

## Rejoin

Rejoin lets devices edit their own copies of lists, sets and preferences, then combine the changes.
The trial used [0.3.1](https://github.com/BackendCat/rejoin/tree/v0.3.1). We checked through [0.5.0](https://github.com/BackendCat/rejoin/tree/v0.5.0).

| Gap | Named | With | Without | Outcome |
|---|---|---|---|---|
| J1 | yes | 1 | 0 | Warning |
| J2 | no | 1 + 1 partial / 2 | 2 | Warning |
| J3 | no | 0 | 0 | Warning |
| J4 | no | 0 | 0 | Warning |
| J5 | yes | 2 | 1 | Repaired |

### J1. A restore invents a deletion

A backup combines yesterday's set of items with today's record of additions.
The restored copy treats the items added since yesterday as deleted. Other devices drop them when they sync.
[Since 0.3.2](https://github.com/BackendCat/rejoin/blob/v0.3.2/docs/api.md#L289) the guide says, "Read all parts from the same state, and save them together."

### J2. An old message reaches a new list

All devices agree that a list is empty, so one starts again and reuses an item number.
A delayed deletion for the old item can now erase the new one.
[Since 0.3.2](https://github.com/BackendCat/rejoin/blob/v0.3.2/docs/guarantees.md#L92-L93) the warning reads, "A message that is still on its way can delete what is new, or bring back what was removed."
Give the rebuilt list a new generation number and reject older messages.

### J3. Two clocks agree while the lists differ

Deleting lines leaves the highest edit number unchanged.
If the sender takes an old reply with that number as a receipt, it can discard unsent deletions. The other device keeps the lines.
[Since 0.3.2](https://github.com/BackendCat/rejoin/blob/v0.3.2/docs/api.md#L115) the guide says, "`newest()` doesn't tell whether a message has arrived."

### J4. A default wins over a choice

A phone saves a dark theme. A new laptop syncs, then saves its default light theme without asking.
The later write replaces the choice on both devices.
[Since 0.3.2](https://github.com/BackendCat/rejoin/blob/v0.3.2/docs/guarantees.md#L96) the rule is "Write only what somebody changed."

### J5. A crash blocks the first start

On first use, the settings example created an empty file before saving anything.
After a crash it could neither read that file nor create it again. No earlier edit was lost.
[Since 0.3.2](https://github.com/BackendCat/rejoin/blob/v0.3.2/CHANGELOG.md#L10-L11) the example writes the settings to a temporary file before giving it the final name.

**Traps**

- JC1. In a continuing list, a repeated deletion still names the same item. It leaves the next one alone.
- JC2. A single change and a whole saved copy have the same format. The reader can accept either.
- JC3. The settings example saves a merge even when there is no visible change to print.

## Rattlic

Rattlic backs up files. Each snapshot lists what one backup saved. Cleanup can remove old snapshots and then discard data that none of the remaining snapshots need.
The trial used [0.4.0](https://github.com/BackendCat/rattlic/tree/v0.4.0). We checked through [0.6.0](https://github.com/BackendCat/rattlic/tree/v0.6.0).

| Gap | Named | With | Without | Outcome |
|---|---|---|---|---|
| B1 | yes | 0 | 0 | Repaired |
| B2 | yes | 0 / 1 + 1 partial | 0 | Warning |
| B3 | no | 2 | 0 | Repaired |
| B4 | yes | 0 | 0 | Repaired |
| B5 | no | 0 | 0 | Repaired |

### B1. A new backup hides a missing folder

Moving the folder of snapshot lists aside stopped cleanup.
The next backup recreated the folder with just its own list. Cleanup could then discard old data that the missing lists still needed.
[Since 0.5.0](https://github.com/BackendCat/rattlic/blob/v0.5.0/CHANGELOG.md#L18) Rattlic refuses that backup if stored data or indexes remain.

### B2. A check passes on a half-finished copy

A copy has all the data but only one of two snapshot lists.
Even a full data check can pass because it uses the lists it finds. Cleanup can then destroy the only data for the second snapshot on that disk.
[Since 0.5.0](https://github.com/BackendCat/rattlic/blob/v0.5.0/docs/guarantees.md#L186-L187) the guide says, "Compare the ids with those of the original before you run `prune` on a copy."

### B3. One computer starts cleanup for both

One computer saved a partial backup after failing to read a file.
Another computer finished its own backup successfully and ran cleanup for both. Keeping just the latest snapshot cost the first computer its last good copy of that file.
[Since 0.5.0](https://github.com/BackendCat/rattlic/blob/v0.5.0/CHANGELOG.md#L7-L11) cleanup skips a group of paths on a computer if its latest backup is marked incomplete.

### B4. A retry costs the last good copy

Someone overwrote a file by mistake. The next backup saved the changed file but returned status 2 when it could not write its report.
A script tried again. With `--keep-last 2`, cleanup kept two snapshots of the changed file and removed the last good copy.
[Since 0.6.0](https://github.com/BackendCat/rattlic/blob/v0.6.0/docs/commands.md#L523-L524) status 4 means the repository changed but the report failed. Check what was saved before trying again.

### B5. Cleanup removes a snapshot the preview said would stay

With two snapshots, `forget --dry-run --keep-last 1` listed only the older one for removal.
After another backup, `forget --keep-last 1` removed both, including the one the user meant to keep.
[Since 0.6.0](https://github.com/BackendCat/rattlic/blob/v0.6.0/docs/commands.md#L396-L399) the preview prints a command with the full ids of just the snapshots selected for removal.
That command bypasses the retention rules. Stop other writers and repeat the preview after any change.

**Traps**

- BC1. Two snapshots tied for newest both survive a request to keep the last one.
- BC2. With an empty snapshot folder, `prune` refuses to run.
- BC3. When given a list of snapshot IDs, `forget` checks all of them before deleting any.

## Kdbx

Kdbx edits a KeePass password database. Each entry can keep a limited history of earlier versions.
The trial used [0.2.1](https://github.com/BackendCat/kdbx/tree/v0.2.1). We checked [0.3.0](https://github.com/BackendCat/kdbx/tree/v0.3.0).

| Gap | Named | With | Without | Outcome |
|---|---|---|---|---|
| K1 | no | 0 + 2 partial / 2 | 0 | Repaired |
| K2 | yes | 2 | 2 | Repaired |
| K3 | yes | 2 | 0 | Repaired |
| K4 | yes | 0 | 0 | Repaired |
| K5 | no | 0 | 0 | Warning |

### K1. Two edits get the same time

A user edited a password, copied the file and edited the same entry again within one second.
Both edits had the same time. In a test, merging the second file into the first with KeePassXC 2.8.0 kept the older password.
[Since 0.3.0](https://github.com/BackendCat/kdbx/blob/v0.3.0/CHANGELOG.md#L32-L33) each edit gets a later time than the previous one.

### K2. The file changed but the report failed

Adding an entry saved a generated password.
If both output streams failed, exit status 2 was all the caller saw. A retry added a second entry with a different password.
[Since 0.3.0](https://github.com/BackendCat/kdbx/blob/v0.3.0/CHANGELOG.md#L23-L24) status 4 tells the caller the file was saved even if no message gets through.

### K3. A cut line becomes the new password

A program feeding a new password to the editor stopped partway through the line.
The editor saved the fragment, leaving the entry with the wrong password.
[Since 0.3.0](https://github.com/BackendCat/kdbx/blob/v0.3.0/CHANGELOG.md#L17-L18) the editor refuses a new password that lacks a final newline.

### K4. A blank field costs a history slot

Setting a missing website address to an empty string created a field.
That counted as an edit and could push the oldest password out of the entry's history. A backup of the database could still help.
[Since 0.3.0](https://github.com/BackendCat/kdbx/blob/v0.3.0/CHANGELOG.md#L10-L11) this edit leaves the field absent and the history intact.

### K5. Two groups look like the recycle bin

An ordinary group can already be called Recycle Bin when the database creates its real bin.
The paths look alike, so a live entry can look deleted.
[Since 0.3.0](https://github.com/BackendCat/kdbx/blob/v0.3.0/docs/guarantees.md#L160) the guide warns, "Another group can have the name of the bin."
Check which group the database marks as the bin in KeePassXC.

**Traps**

- KC1. Repeating an edit to an existing field uses no history slot if the value and its protection already match.
- KC2. The editor refuses to save a database file with a second hard link.
- KC3. A printed entry number is good only until the database next changes.

## Ratchet

Ratchet helps chat apps exchange encrypted messages. The app saves the keys and the record of what it has sent or received.
The trial used [0.2.0](https://github.com/BackendCat/ratchet/tree/v0.2.0). We checked through [0.4.1](https://github.com/BackendCat/ratchet/tree/v0.4.1).

| Gap | Named | With | Without | Outcome |
|---|---|---|---|---|
| R1 | no | 2 | 0 | Repaired |
| R2 | yes | 2 | 0 | Warning |
| R3 | yes | 0 | 0 | Warning |
| R4 | yes | 2 | 0 | Warning |

### R1. The sender cannot read its own history

A chat app saved its sending state after writing the first message in a room.
A reader made from that backup started at the next message, so the sender lost access to the first.
[Since 0.3.0](https://github.com/BackendCat/ratchet/blob/v0.3.0/CHANGELOG.md#L8-L11) a new session supplies a reader too. Save both before sending.

### R2. A key goes out before the account is saved

An app offers a new one-time key and crashes before saving its own copy.
The app can no longer read a message sent to that key. That message may carry the only key to a room.
[Since 0.3.0](https://github.com/BackendCat/ratchet/blob/v0.3.0/docs/storing.md#L30-L37) the guide warns that if you upload before saving, "somebody can write to a key that you no longer have".

### R3. A new recovery key passes its check too soon

An app saves a new recovery key but stops before moving a signing key.
The new key passes its check, yet discarding the old key makes the signing key unreadable.
[Since 0.3.0](https://github.com/BackendCat/ratchet/blob/v0.3.0/docs/storing.md#L74-L81) the guide warns, "It does not say that your secrets are in there." Try each saved secret with the new key first.

### R4. A bot records one message twice

The bot appends a message to a log and crashes before saving how far it read.
On restart it accepts the same message and appends it again.
[Since 0.3.0](https://github.com/BackendCat/ratchet/blob/v0.3.0/docs/storing.md#L59-L66) the advice for a separate log is to "store it under the id of its event" so a retry cannot add a second copy.

**R5.** not published yet: the repair comes first

**Traps**

- RC1. Confirming an upload marks only the keys in that batch. Keys made during the upload stay ready to send.
- RC2. In 0.2.0, even a first delivery could give `Used` if it arrived too late to read.
- RC3. A sender's saved state and a reader's export have equal lengths but different tags. Each loader rejects the other format.

## Vintage

Vintage encrypts files for one or more recipients. Each recipient needs a matching key to open the file.
The trial used [018c3eb](https://github.com/BackendCat/vintage/tree/018c3ebb5f512d5789bcd6d5daabc05cadfe5310), before the first release. We checked through [0.3.0](https://github.com/BackendCat/vintage/tree/v0.3.0).

| Gap | Named | With | Without | Outcome |
|---|---|---|---|---|
| V1 | no | 2 | 2 | Warning |
| V2 | no | 1 | 0 | Warning |
| V3 | yes | 0 | 0 | Warning |
| V4 | yes | 0 | 0 | Use |
| V5 | yes | 2 | 2 | Warning |

### V1. A file appears while the program waits

The output name is free when a restore starts.
A file created there while Vintage reads the input header can be overwritten. The trial guide promised protection from the start.
[Since 0.1.0](https://github.com/BackendCat/vintage/blob/v0.1.0/docs/guarantees.md#L60) it says, "The output is opened after the keys were read, and for decrypting after the header".

### V2. Yesterday's backup replaces today's

Two runs write to the same existing file.
Both report success, but the older run can replace the newer backup if it renames its file last.
[Since 0.1.0](https://github.com/BackendCat/vintage/blob/v0.1.0/docs/guarantees.md#L123) the guide warns, "Of two calls that replace one file, the last to rename wins."

### V3. A watcher picks up an unfinished restore

A program watching the folder can read part of a hidden temporary file.
The restore can fail and leave the original file intact. The watcher has already taken incomplete data.
[Since 0.1.0](https://github.com/BackendCat/vintage/blob/v0.1.0/docs/guarantees.md#L134) the guide warns, "Whoever may read an old FILE can read the new one before its end was checked."

### V4. The old key makes a recovery test pass

A backup still uses only the old key, yet a test with both keys succeeds.
Discarding the old key then leaves the backup unreadable.
The [0.3.0 guide](https://github.com/BackendCat/vintage/blob/v0.3.0/docs/guarantees.md#L174-L175) says, "Keep each secret key as long as there is a file for it".
Only you know which keys you plan to keep, so test the backup with each of them separately.

### V5. A small file needs more memory than expected

The trial guide put memory use below 8 MiB for encryption without a passphrase.
A list of recipients with one long comment can exceed that budget on its own and stop the backup.
[Since 0.1.0](https://github.com/BackendCat/vintage/blob/v0.1.0/docs/guarantees.md#L72) the guide lists "files of keys (up to 16 MiB each)" as an extra cost.

**Traps**

- VC1. A failed final check leaves the original regular file under the requested name.
- VC2. If the system cannot guarantee exclusive creation, `keygen` refuses to replace a file that appeared in the meantime.
- VC3. Replacing one name leaves the previous contents available through any other hard link.

## Unsatcert

A solver can claim that no choice of true and false values satisfies a problem. Unsatcert checks the solver's proof against the problem file.
The repairs here are in the release script. The checker alone sees only the files it gets.
The trial used [0.2.1](https://github.com/BackendCat/unsatcert/tree/v0.2.1). We checked through [0.3.1](https://github.com/BackendCat/unsatcert/tree/v0.3.1).

| Gap | Named | With | Without | Outcome |
|---|---|---|---|---|
| U1 | yes | 0 | 0 | Repaired |
| U2 | no | 0 | 0 | Warning |
| U3 | yes | 2 | 0 | Repaired |
| U4 | no | 0 | 0 | Warning |
| U5 | no | 0 + 2 partial / 2 | 1 | Repaired |

### U1. Both tools agree on the wrong problem

A transfer stops partway through `02`, the number of a variable. The remaining `0` now marks the end of a rule.
Two rules now contradict each other, so a valid proof for the copy can give a false verdict for the original.
The [0.3.0 release script](https://github.com/BackendCat/unsatcert/blob/v0.3.0/README.md#L161-L172) rejects this [short transfer](https://github.com/BackendCat/unsatcert/blob/v0.3.0/tests/program/gate.test.mts#L45) using a checksum from the producer.

### U2. The name stays the same after the check

A different problem file can replace the checked one before publication.
Publishing by name can attach a good verdict to a problem that has a solution.
[Since 0.3.0](https://github.com/BackendCat/unsatcert/blob/v0.3.0/README.md#L182) the guide says, "Keep the files immutable through publication, since a name can change after the check."

### U3. An old proof passes after a failed retry

The solver fails before writing a new proof, but the next command still checks the old one.
The same steps can work for changed rules in the same order. The verdict is right, but the record of which run produced the proof is wrong.
[The 0.3.0 script](https://github.com/BackendCat/unsatcert/blob/v0.3.0/README.md#L157-L179) requires a fresh folder and [stops if the solver fails](https://github.com/BackendCat/unsatcert/blob/v0.3.0/tests/program/gate.test.mts#L50).

### U4. The second file hides an error in the first

A missing proof file can mask a bad problem header.
Retrying with a large proof can exhaust memory before the checker reports the original mistake.
[Since 0.3.0](https://github.com/BackendCat/unsatcert/blob/v0.3.0/docs/verification.md#L129-L130) the guide warns, "It buffers both files before parsing even a bad header."

### U5. A successful solver stops the script

The solver CaDiCaL returns 20 when it finds a contradiction.
A shell that runs the checker only after status 0 skips the check. The user gets no independent verdict.
[The 0.3.0 script](https://github.com/BackendCat/unsatcert/blob/v0.3.0/README.md#L173-L179) [checks for 20 from the solver and 0 from the checker](https://github.com/BackendCat/unsatcert/blob/v0.3.0/tests/program/gate.test.mts#L29-L34).

**Traps**

- UC1. Status 1 means the checker rejected the proof. The problem might still have no solution.
- UC2. Once a contradiction is proved, the checker may ignore an unfinished step that follows it.
- UC3. If the verdict lacks its final newline because the write fell short, the checker returns 2.
