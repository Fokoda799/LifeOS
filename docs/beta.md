# Private beta (5-10 people)

Goal: find out whether real people can sign up, understand Money, and come back, before anyone else sees LifeOS.

## Success looks like (after 2 weeks)

- At least 5 testers finished sign-up and added an account and a transaction without help.
- At least 3 used it on 3 or more different days.
- No open data-loss or wrong-balance bug.
- Every piece of feedback is in the log ([beta-feedback-log.md](beta-feedback-log.md)) with a decision.

## Who to invite

5 to 10 people you can talk to. Mix on purpose: 2-3 who budget already, 2-3 who never did, at least one per language (English, French, Arabic), and both phone and desktop users. Do not invite family-only; you need at least a few honest critics.

## Before you send the first invite

- [ ] Production is deployed and `scripts/smoke.sh <web-url>` passes (docs/deployment.md).
- [ ] The "Database backup" workflow ran green at least once (docs/backups.md).
- [ ] Real SMTP works: register a fresh account and receive the code.
- [ ] `NEXT_PUBLIC_CONTACT_EMAIL` is set and the privacy and terms pages show it.
- [ ] Error tracking is on (`SENTRY_DSN`, `NEXT_PUBLIC_SENTRY_DSN`) and you get a test error.
- [ ] You tried "Send feedback" from the user menu and saw the row in the database (below).

## Invite message

Short and personal beats a form. Send it one by one.

> Hi <name>, I built a small app to track money (accounts, budgets, goals) and I'd love your honest opinion. It takes 10 minutes to try: <web-url>. It's an early version, so things will break. There's a "Send feedback" item in the menu at the bottom left: use it whenever something annoys or confuses you. Thanks, <you>

> Salut <prénom>, j'ai créé une petite application pour suivre l'argent (comptes, budgets, objectifs) et j'aimerais ton avis sincère. Compte 10 minutes pour l'essayer : <url>. C'est une première version, des choses vont casser. Il y a « Envoyer un avis » dans le menu en bas à gauche : utilise-le dès que quelque chose t'agace ou te perd. Merci, <toi>

## Two weeks

| When   | What you do                                                                                                                      |
| ------ | -------------------------------------------------------------------------------------------------------------------------------- |
| Day 0  | Send the invite. Offer a 15-minute call, and watch them sign up if they accept (do not help unless they are stuck for a minute). |
| Day 2  | Ask one question: "Did you get to add a transaction?" Fix blockers the same day.                                                 |
| Day 7  | Check who came back. Message the ones who did not: "What stopped you?"                                                           |
| Day 14 | 15-minute chat with 3-5 people (questions below). Decide what is next.                                                           |

Questions for the chat: What did you expect to see first? What did you try to do that you could not? What would you miss if it disappeared? What would make you recommend it?

## Reading the feedback

Everything sent from the app lands in the `feedback` table. In the Neon SQL editor (or `psql` with the direct string):

```sql
select f."createdAt", u.email, f.category, f.page, f.message
from feedback f join users u on u.id = f."userId"
order by f."createdAt" desc;
```

Only you can read it. If a tester deletes their account, their feedback is deleted with it.

## Triage (once a day, 10 minutes)

1. Copy every new message into the log with a date and the tester.
2. Decide: **Fix now** (blocks sign-up, loses data, wrong numbers), **Backlog** (idea, add to the tracker Backlog sheet), **Won't do** (say why), or **Need more info** (ask them).
3. Reply to the tester when something they reported ships. This is what keeps them testing.

## Ending the beta

Decide with the success list above. If it passes: fix the "Fix now" items, then open sign-up. If not: write what you learned in the log and plan another round with the same people.

## Be honest with testers

Tell them it is an early version, that their data is real and protected (backups, privacy policy), and that they can export or delete everything from Settings.
