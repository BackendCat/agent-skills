---
name: auditing-seams-and-lifetime
description: Use when a program or library keeps state that people rely on (files, backups, keys, queues, databases, sync, releases) and all tests or proofs pass -- before a release, after adding a save, delete, cleanup, retry or upgrade path, or when data was lost although no function was wrong. Finds requirements that are missing between parts and over time, not lines that break a known one.
---

# Auditing seams and lifetime

Tests and proofs of individual calls can miss what happens between two parts of a program or over many calls. The case behind this skill: new, wrongly made backups replaced good old ones. Every function was right.

## Steps

1. **Zones.** For each part (package, program, script, file system, other programs, the person): one sentence for what it promises, one for what it takes for granted.
2. **Seams.** For each pair of neighbours: what does one take for granted that the other never promised? Always ask these pairs: error / nothing there; empty / missing; partial / whole; old / new version; "done" for the caller / done on the disk; the same file by two names; "it changed" / "to what".
3. **Life.** Walk through histories of five steps and more, never single calls: first use, daily use, a cut at any step, a full disk, two computers, two versions, a restored copy, a changed key, the same thing done twice or half, a hundred times the size, the day when it is needed.
   The question at each step: **can a good state be replaced by a worse one while everything says ok?**
4. **Shared fate.** What is lost together? The copy and its key on one computer, two copies written by one faulty run, the check and the thing it checks made by the same code. For each thing that must survive, name the one event that takes all of it.
5. **Advice.** For this step and the next, use a disposable copy, made-up data and isolated services. If you can only read the code, say which steps you did not run. Follow the program's own messages as a tired person would. A message that is untrue after a rare error causes the next loss. Write the documented
   way out of trouble as code, word for word, and let the histories of step 6 use it.
6. **Try it.** Run the program through random sequences of actions. Record the seed so you can repeat each sequence. Compare the results with a small model of what a person expects. Try a minute first, then thousands of sequences.
   - Check each file after each step. A successful nightly backup can still omit the only copy of one file.
   - If a warning excuses a loss, check that the condition it warns about actually occurred in that sequence.
   - What the model leaves out, it can't find. List these exceptions, each with the sentence of the documents that allows it.
   - Plant faults that need several steps. If one isn't found, the histories are too tame. Cut a failure down to its shortest steps before you judge it.
7. **Requirement.** For each gap: the missing sentence, and where it is held: type, contract, theorem over sequences, test, or a plain warning. A contract of one call can't hold a promise about a sequence.

## When the list is done

The list comes from cases that happened. The next one will be of a kind that isn't here. So put it away and ask once more: if this still failed the people who rely on it, what would have been the reason? Which question did nobody ask? What do all the parts take for granted together? If you find something of a new kind, report it as a gap of this method too, with the question that would have found it.

## Where to stop

Requirements can be widened without end. Keep one if a person who uses the program as documented would be harmed and surprised, and drop it if it needs a lying disk, a hostile administrator or a step the documentation forbids. Then one line under "not promised" is enough.

## Found this way

| Seam or history | What happened |
|---|---|
| rename succeeded, the folder's sync failed | The message said "not sent and not kept"; the draft was kept, and the person sent it twice |
| status 200 without a receipt | The only draft was deleted, and nothing had arrived |
| input and output are one file by two names | A secret key was overwritten with status 0 |
| an earlier command failed but its output looked complete | A valid encryption of four bytes replaced a good backup with status 0 |
| the reader stopped before checking the end of the stream | A file without its last piece, noticed only on the day it is needed |
| later backups were never compared with an incomplete backup | A disk first saved in that backup went missing. Cleanup removed its only copy with status 0. The simulation had skipped incomplete backups |
| another program writes into the same history | restic saved an empty folder with status 0, and the next cleanup removed the last full copy |
| a contact removed a stolen phone, but fetching the new device list failed | The message went out with the old key, and the stolen phone read it |
| the documented way back from an old copy | Following the recovery instructions silently lost unsent messages and messages waiting for a key |

## Common mistakes

- Listing functions instead of zones: then the seams don't show.
- Walking single calls and naming that "lifetime".
- Calling it a bug of one part. Usually both parts are right, and the sentence between them is missing.
