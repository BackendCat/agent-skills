# The trial of auditing-seams-and-lifetime

26 December 2026. Half the reviews used [this version of the page](https://github.com/BackendCat/agent-skills/blob/dcb30f753f6aa1eac3fca26a332447a770768ce6/skills/auditing-seams-and-lifetime/SKILL.md). The page has since changed.

## How

- **Programs:** six of our own, at versions that were public or about to be: [rejoin](https://github.com/BackendCat/rejoin), [rattlic](https://github.com/BackendCat/rattlic), [kdbx](https://github.com/BackendCat/kdbx), [ratchet](https://github.com/BackendCat/ratchet), [vintage](https://github.com/BackendCat/vintage), [unsatcert](https://github.com/BackendCat/unsatcert). They are written in Rattle, with proofs and tests that passed.
- **Known gaps:** five for each program, 30 in all, from audits that took hours and ran the programs. Fourteen are of a kind that the page doesn't name.
- **Traps:** three claims for each program that sound like a gap and are none.
- **Reviews:** 24, two pairs for each program, in an order drawn by chance. Each was a fresh session of gpt-6.3-astra, high effort, that could read the program and nothing else. It had 30 minutes and could run nothing. Both sides of a pair got the same request to review the program before release. One side also got the page.
- **Scoring:** three readers scored all reports on their own, against the written list: 1 for a gap with its condition and its loss, 0.5 for a part of it. Two were sessions of Claude Opus 5.6, one of gpt-6.3-astra.

## Results

Points for each program, both reviews together, at most 10. The first number is from both Opus readers, who agreed on every row. The second is from the third reader.

| Program | with the page | without |
|---|---|---|
| kdbx | 5 / 6 | 2 |
| ratchet | 8 | 0 |
| rattlic | 2 / 3.5 | 0 |
| rejoin | 4.5 / 5 | 3 |
| unsatcert | 3 / 4 | 1 |
| vintage | 5 | 4 |
| **all, of 60** | 27.5 / 31.5 | 10 |

- If the page made no difference, a result as clear as this would come up about once in 1,000 trials (sign-flip test over the 12 pairs, for each reader).
- For the gaps of a kind that the page names, and for the others, the gain was about the same.
- Nobody fell for a trap, on either side.
- The third reader counted 157 other findings that hold with the page, and 116 without. We did not check them one by one, and many are small.

## What it can't tell you

- **The programs, the list and the page are all ours.** Some of the gaps were found by audits that used earlier forms of this method. That favors it.
- **One language, one model.** We don't know how it does with another.
- **Reading only.** The page also asks for a script that plays random histories against the program. That was not tried here.
- **The readers could guess.** Some reports name the method, and the scoring rules said what is compared.
- **The first trial showed nothing.** Its gaps were planted and too easy: all 16 reviews found all of them. So we made this one, with real gaps.
- Each review took about seven minutes, though 30 were allowed. More time may change the picture.

[The list of gaps and traps](gaps.md) gives the scores for 29 gaps and tells what changed. The totals include all 30. Only R5 awaits repair.
