# agent-skills

Instructions for coding agents that review programs and proofs. Both methods can miss serious faults. Only the audit was tested with and without the instructions.

## auditing-seams-and-lifetime

**For programs that keep something people rely on: files, backups, keys, queues, sync.** It looks for losses that happen although every function is right and every test passes.

The case behind it: a backup program made a new, incomplete backup, and its cleanup then removed the good old ones, as it was told to. No function was wrong. Nobody had written down that a worse copy must not replace a better one.

A reviewer usually reads one function after another. This makes the agent look between them and over time instead:

1. What does each part take for granted that the one beside it never promised?
2. What happens over five steps and more: a crash in between, a full disk, two computers, an old copy restored, the same thing done twice?
3. At each step: can a good state be replaced by a worse one while everything says "ok"?

For each gap, the reviewer states what must stay true and whether a type, a test or a warning can address it.

[Read the instructions](skills/auditing-seams-and-lifetime/SKILL.md) or see [how a checked backup can lose a file during cleanup](docs/gaps.md#b2-a-check-passes-on-a-half-finished-copy).

### Install

For Claude Code, start in an empty folder. This installs the skill for all your projects. If the destination exists, the copy stops. Compare your version with the download before replacing it.

```sh
(
git clone https://github.com/BackendCat/agent-skills || exit 1
skill=auditing-seams-and-lifetime
mkdir -p ~/.claude/skills || exit 1
tmp=$(mktemp ~/.claude/skills/.copy.XXXXXXXX) || exit 1
trap 'rm -f "$tmp"' EXIT
cp agent-skills/skills/"$skill"/SKILL.md "$tmp" || exit 1
mkdir ~/.claude/skills/"$skill" || exit 1
mv "$tmp" ~/.claude/skills/"$skill"/SKILL.md
)
```

Then ask the agent to audit how the parts of your program work together and what happens to the data over time. Other agents can read the file as plain text. The trial used reading alone. Running the tests in step 6 needs a disposable environment with made-up data.

### Does it help?

In our trial, yes. We took six of our own programs and 30 ways to lose something that long audits had found in them. The same model reviewed each program four times, twice with an [earlier version of the page](https://github.com/BackendCat/agent-skills/blob/dcb30f753f6aa1eac3fca26a332447a770768ce6/skills/auditing-seams-and-lifetime/SKILL.md) and twice without.

| | with the page | without |
|---|---|---|
| share of possible points | 46 to 53 % | 17 % |
| time for a review | 6 min 51 s | 5 min 16 s |

Three readers scored the reports. A finding earned one point for both the cause and the loss, or half a point for part of the answer. The range shows where the readers disagreed. They could guess which reports used the page. In 11 of 12 pairs the review with the page scored higher. One pair tied.

Depending on the reader, 13 or 14 of the 30 gaps went undetected in every review. Read [how the trial worked and what it cannot tell you](docs/trial.md).
We describe [29 gaps and all 18 false alarms used to test the reviewers](docs/gaps.md). One gap was withheld pending a repair.

## checking-proof-meaning

**For a proof that people rely on.** What wrong program would still pass?
Read the theorem before the documentation. Write down a wrong answer
the theorem allows, then try that change in a disposable copy.
The examples use Rattle. The questions apply to any proof language.

[Read it](skills/checking-proof-meaning/SKILL.md) or use the
install block in a new folder with `skill=checking-proof-meaning`.

One reviewer tried the page on two parsers in the terminal viewer
turnabout 0.2.1. The reviewer predicted that pressing q could
register as x and that the video parser could leave a newline before
the next frame. Both changes passed the proof check. Tests caught
both. This small trial had no comparison group. It shows two ways
to tell what the tests add.

[Try the kiosk example](examples/wrong-answer). Predict which change the
proof catches and which wrong answer reaches the screen.

## License

[MIT](LICENSE)
