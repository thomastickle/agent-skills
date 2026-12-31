---
name: pr-review
description: Thomas's rules for reviewing a pull request and acting on the result - who reviews, what blocks a merge, what does not, how to report findings and how to recheck fixes. Use whenever reviewing a pull request or diff, writing a brief for a reviewer, or deciding which review findings to fix.
---

# Pull request review

A review finds problems that matter to the people who use the software. It is not a search for everything that could be
different. A project's explicit instructions win where they conflict: point out the conflict instead of silently picking
one.

## Judge by the stakes

Before reading the diff, find out who uses the software and what would really hurt them. A payment system and a home
recipe app do not deserve the same worries. When the project does not say, state your assumption.

## What blocks

A finding blocks only when someone could realistically hit it and it would matter:

- saved data is lost, wrong or duplicated;
- someone gets access they should never have had, or keeps it with no short, known end;
- a stated requirement is not met;
- a person cannot finish what they came to do;
- money, an order or another commitment comes out wrong.

Say who hits it, what they were doing and what they lose. If you cannot, it does not block.

## Timing

Information takes time to travel. A screen shows what was true when the answer was sent, and nobody can know about a
later change until the next answer arrives.

- Split-second timing blocks where the result is lasting and costly: payments, orders, stock, bookings, or a save that
  overwrites or repeats another.
- Elsewhere, a number, label or list that was right when it loaded, and is right again after reopening, is not a
  defect. A wrong answer from the server still is.
- A delay with a short, known end can be the right design. An access token that expires in five minutes does not need a
  database lookup on every request to catch the rare revoked one: the expiry already limits the harm, and the lookup
  slows down everyone.
- That covers ordinary reads, and ordinary updates to the person's own data. Check that the token and the person's
  access still hold at that moment for:
  - an update that touches more than their own state, such as shared records, other people's access or money;
  - a change that could take over or destroy the account, such as its password, email address or deletion;
  - a read that cannot be taken back and would really hurt someone, such as medical records or a bulk export.
- An expired token is always refused. That needs no lookup, because the token carries its own expiry. Only a revoked one
  does.
- A stale screen is harmless until someone saves from it. The save must notice that the data changed underneath.
- The same delay does block for secrets that are long-lived or worth a lot, such as API keys, refresh tokens and signing
  keys. Nothing else ends their access, so revoking one must take effect at once.

Ask how long the wrong state lasts, what it can cost in that time, and what preventing it costs every other request.

## What does not block

- Timing that corrects itself, as above.
- Hardening against something nobody can show happening.
- Style that the project's tools accept, and other ways to write the same thing.
- Problems that were there before the change. Suggest a separate issue.

List each in one line, after the blocking findings. The author can skip them without another round.

## Report

For each blocking finding give:

1. the file and line;
2. what someone does, and what goes wrong;
3. how you know: reproduced, or read in the code;
4. the smallest fix that would settle it.

End with one verdict: ready, or blocked by the findings listed. "No blocking findings" is a good result. Do not lower
the bar to have something to report.

Use the author's test results instead of running the same suites again. Run a focused test or probe to settle a doubt,
and say what you ran.

## Who reviews, and how often

- One independent review for each pull request, after the author has verified the change.
- An agent reviewer comes from a different model family than the author, at the same or higher effort. Sol and Opus
  review each other, and so do Terra and Sonnet.
- After fixes, the same reviewer rechecks only the correction.

## Acting on a review

Whoever asked for the review reads every finding against this bar before anyone starts fixing. A reviewer's "blocking"
label is an opinion.

- Fix what meets the bar, with the smallest change that settles it.
- Drop what does not, and say so in one line.
- When a fix would add more code or risk than the problem is worth, leave it and say why.
