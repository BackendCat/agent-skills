---
name: checking-proof-meaning
description: Use when reviewing a proved library, a README or a release claim. Check whether the theorem covers what a caller relies on. Works with any proof language.
---

# Checking proof meaning

A checker can accept a correct proof of a weaker statement than a reader needs.
The measure is **a wrong program that still passes**. Give one input, the
answer or event a person needs and the different one the proof allows.

## Read twice

1. Pin the revision, proof target, language version and options. Hide the
   promise, comments and tests. Read the theorem as a caller. Expand the
   definitions you have. Mark any missing ones as unknown. Check types, default
   contracts, assumptions, excluded modules and trusted code.
2. Write one sentence in plain words. Who supplies each premise? For which
   inputs must it return? What follows on success, on refusal, on panic and
   after a change of state? Try empty input and the first nonempty input.
   Distinguish zero from a positive lower bound. For example, consuming
   1 to n bytes on success rules out success at n = 0. Consuming at
   most n permits zero. Keep the first sentence.
3. Reveal the promise and its surrounding limits. Match each part to the
   cited evidence. Separate proof, test, inspection and assumption. Look at
   all cited lemmas and the calls between them. Check that one can actually
   supply the premises. A comment can describe behaviour without claiming
   a proof. Split valid but incomplete input from an already invalid
   prefix. Try a success and each kind of refusal.

In Rattle, read BUILD.bazel, crate and function attributes, requires,
ensures and specs/*.antt. An ensures applies when the call returns.
A never_panics call may loop. A total call also has to end under the
language's scheduling and resource assumptions. Check the spelling.
A crate's total(derives) leaves out handwritten bodies.

## Seven ways a true theorem can say too little

These are examples of changes to try in a disposable copy. Check the
contracts in your version before drawing a conclusion.

1. **Only one direction.** In unsatcert, true implies unsatisfiable.
   A checker that throws away a successful replay and says false can
   satisfy that implication. Can the caller lose a required success?
2. **Missing premise.** In treelog, a smaller log need not be a prefix
   of a larger one. The Older relation needs a consistent path.
   follow(2,1,[],zeroRoot,zeroRoot) has no valid path and gives None.
   Which input, state or mode makes the conclusion apply?
3. **Wrong observation.** DKIM counts canonical bytes. In simple mode
   adding an empty line after "a" leaves that count at three. Could two
   different inputs look the same in the model? Check a boundary value
   against an independent expected answer.
4. **Unspecified alternative.** A signed earlier ratchet message could
   get Malformed instead of TooEarly. Write out every error and the next
   state. Would the caller take the right next step?
5. **No progress.** An infinite loop in the KDBX random byte generator
   Fresh::draw still satisfies a no-panic claim. Does anything require an answer, including on the empty input?
6. **Work or order left out.** In passhash, deriving a key before
   TooCostly can give the same answer. Does the proof count work or
   constrain which call can happen first? Try a duplicate call.
7. **A gap at the caller.** Ratchet can hand back the updated state
   after a client reports a successful save without writing. Follow one call to
   the outside. Who checks the arguments, write, status or displayed text?

## Cheap replay

- Work in a disposable copy. Build the smallest target that checks the
  statement. Confirm proof checking is on. In Rattle use a proved
  `bazel build //package:crate`. A development run gives no verdict.
- Change one observable on one input. Leave the statement, assumptions
  and tests fixed. Keep the original path if a proof names its steps.
  Put at least a third of a batch in callers and scripts. Never run
  a planted hang or an unsafe change. Report three answers separately. Does the statement
  allow the change on paper? Does the same proved build accept it?
  Do the tests catch it? Mark any check you skipped.
- A passing change counts only if it violates the part actually claimed
  as proved. A failure of the proved build counts only
  after reading the failed goal. Broken syntax, renamed proof terms or
  an unrelated failure settle nothing. For a suspected model error, check
  a small equation in the logic with a hand-computed right side.
- Record revision, exact command, smallest patch, input, expected and
  allowed outcome, harm and evidence. Distinguish a weakness in a claim
  from an observed defect in shipped code. Try a stronger theorem first,
  without new caller obligations. Rerun the same change and inspect the
  rejection. Otherwise propose the smallest test or qualification.

## Limits

A few changes cannot show completeness or rank libraries. A proof and
its model can share a mistake. This review does not establish compiler
soundness, the truth of axioms, real resource bounds or the behaviour
of a whole system over time. Ask what would still go wrong if every
sentence matched its proof.
