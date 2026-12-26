# agent-skills

Instructions for coding agents. One goes in here only after a blind trial showed that it helps.

## auditing-seams-and-lifetime

**For programs that keep something people rely on: files, backups, keys, queues, sync.** It looks for losses that happen although every function is right and every test passes.

The case behind it: a backup program made a new, incomplete backup, and its cleanup then removed the good old ones, as it was told to. No function was wrong. Nobody had written down that a worse copy must not replace a better one.

A reviewer usually reads one function after another. This makes the agent look between them and over time instead:

1. What does each part take for granted that the one beside it never promised?
2. What happens over five steps and more: a crash in between, a full disk, two computers, an old copy restored, the same thing done twice?
3. At each step: can a good state be replaced by a worse one while everything says "ok"?

It ends with the missing sentence for each gap, and whether a type, a test or a warning should hold it.

[Read it](skills/auditing-seams-and-lifetime/SKILL.md): one page.

### Install

For Claude Code:

```sh
git clone https://github.com/BackendCat/agent-skills
mkdir -p ~/.claude/skills
cp -r agent-skills/skills/auditing-seams-and-lifetime ~/.claude/skills/
```

Then ask: "Audit the seams and the lifetime of this before we release it." Any other agent can be told to read the file: it is plain text and needs no tools.

### Does it help?

In our trial, yes. We took six of our own programs and 30 ways to lose something that long audits had found in them. The same model reviewed each program four times, twice with the [version of the page we tested](https://github.com/BackendCat/agent-skills/blob/dcb30f753f6aa1eac3fca26a332447a770768ce6/skills/auditing-seams-and-lifetime/SKILL.md) and twice without.

| | with the page | without |
|---|---|---|
| found of the known gaps | 46 to 53 % | 17 % |
| time for a review | 6 min 51 s | 5 min 16 s |

Three readers scored the reports without being told which was which. The range is where they differ. In 11 of 12 pairs the review with the page found more, and in one both found the same.

Depending on the reader, 13 or 14 of the 30 gaps went undetected in every review. Read [how the trial worked and what it cannot tell you](docs/trial.md).
We describe [29 of the 30 gaps and all 18 traps](docs/gaps.md). One gap still awaits repair.

## checking-proof-meaning

**For a proof that people rely on.** What wrong program would still pass?
Read the theorem before the promise, write down one answer it allows,
then try the change. The examples use Rattle. The questions apply to
any proof language.

[Read it](skills/checking-proof-meaning/SKILL.md) or copy the
`skills/checking-proof-meaning` folder as above.

In a blind trial one reader used the page on two parsers in turnabout
0.2.1. It predicted that a key could change from q to x and that a
reader could leave the newline of a film header behind. Both changes
passed the proof check. Tests caught both. This small trial had no
comparison group. It shows two ways to tell what the tests add.

[Try the kiosk example](examples/wrong-answer). Predict which change the
proof catches and which wrong answer reaches the screen.

## License

[MIT](LICENSE)
