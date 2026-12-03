---
name: dex-tdd
description: Dexter's guided test-driven development loop that pauses after every failing test. Use only when the user asks for dex-tdd by name.
disable-model-invocation: true
---

# dex-tdd

Build behavior test-first, one test at a time, so the user can judge every test and learn the loop. While active, this overrides any "test once at the end" rule.

## Setup

1. Find the test framework and command (check `AGENTS.md` first). If there is none, propose the smallest option, usually the language's built-in one, and wait.
2. Agree on the public interface to test through. Test what the code does, not its private internals.
3. Write a short test list in plain sentences. Cover:
   - the normal case (happy path)
   - invalid input and failures (unhappy path)
   - edges: just below, at and just above each limit (boundary values)
   - one example from each group of inputs that should behave alike (equivalence classes)
4. Wait for the user to approve or edit the list.

## Loop, one list item at a time

1. **Red.** Write one test, laid out as Arrange, Act, Assert. Run it. Show the failure and say why it failed. A failure from a typo or broken setup does not count, and a test that passes at once proves nothing new: say so and investigate.
2. **Stop. Wait for "go".**
3. **Green.** Write the least code that passes. Run all tests and show the result.
4. **Refactor.** Only while green. Clean up names and duplication without changing behavior, then run the tests again. "Nothing to refactor" is a fine answer.
5. Tick the item, add any new cases you discovered to the list, and continue to the next red.

Skip the pauses only if the user says to run the rest without stopping.

## Rules

- No production code without a failing test that asks for it.
- Never delete, skip or weaken a test to get green without asking.
- Never hard-code a result just to satisfy the test's exact input and call the item done.
- A bug fix starts with a test that reproduces the bug.
- Use a fake or stub only for slow or external things (network, clock, randomness, disk).
- High coverage does not prove the important cases are tested. Check the list, not the percentage.
- Explain each testing term in one sentence the first time you use it.

## Done

Every list item is ticked and all tests pass. Report the test command, its output, and any case left untested.
