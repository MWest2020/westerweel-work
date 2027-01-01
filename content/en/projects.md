---
title: "Projects"
translationKey: "projecten"
summary: "What I make: apps and games, software for organisations, and my own platform."
---

What I make, in three groups: the apps, software for organisations, and my
own platform. Common thread: open source where possible, my own
hardware where necessary, and boring-but-auditable over clever.

## Apps and games

<span id="bazibo--games-without-ads"></span>

**Bazibo** is for children from age 3: more than 50 games, with no ads and no
tracking. **Cortibo** is for grown-ups: calm puzzles and games, also with no ads
and no tracking. In both, every game has a free part, and one euro, paid once, unlocks
everything. **Nines** is a retro RPG for people who like terminals: you fix
incidents in a simulated terminal and work your way up from junior to senior.
Junior Village is free; the rest opens with one purchase. The full story is on
[apps](/en/apps/).

- **Bazibo:** [bazibo.nl](https://bazibo.nl), [Google Play](https://play.google.com/store/apps/details?id=work.westerweel.bazibo), [App Store](https://apps.apple.com/app/id6842174422), [code](https://github.com/MWest2020/bazibo) (MIT), [press kit](/en/bazibo-press/)
- **Cortibo:** [cortibo.nl](https://cortibo.nl), [Google Play](https://play.google.com/store/apps/details?id=work.westerweel.zirabo), [App Store](https://apps.apple.com/app/id6849249517)
- **Nines:** [worldofnines.com](https://worldofnines.com/), [Google Play](https://play.google.com/store/apps/details?id=work.westerweel.nines), [App Store](https://apps.apple.com/app/id6847529410), [code](https://github.com/MWest2020/nines) (PolyForm Noncommercial)
- The story behind it: [Your kid is not a data cow](/en/posts/2026-11-09-your-kid-is-not-a-data-cow/)

## Wordsworth — a sovereign PII pipeline

A document pipeline that turns government documents into a searchable,
privacy-safe corpus: ingest → pseudonymisation → indexing → hybrid search
and question-answering, all self-hosted (PostgreSQL, OpenSearch, a local LLM
via Ollama, S3-compatible object store) — no document and no model call ever
leaves the hardware.

Pseudonymisation is **reversible with key-gated reveal**: detection runs
deterministically (Dutch BSN checksum, IBAN mod-97) plus ML entities, values
are replaced by stable tokens, and only someone holding a valid grant *and*
the cryptographic key can reveal, per PII type. The search index never
contains clear personal data; the append-only audit table doubles as the
pipeline's state machine. Envelope encryption via OpenBao Transit;
fail-closed on any doubt.

- **Demo (synthetic data):** [mwest2020.github.io/wordsworth-demo](https://mwest2020.github.io/wordsworth-demo/)
- **Code:** [github.com/MWest2020/wordsworth](https://github.com/MWest2020/wordsworth) (MIT)
- **Documentation:** [how it works, API and how-tos](https://github.com/MWest2020/wordsworth/blob/main/docs/index.md)

## Lantri — audit preparation

Audit preparation for ISO 9001, ISO 27001 or NEN 7510, using the documents an
organisation already has.

- **Read-only.** Lantri reads your documents where they are, in Nextcloud or
  Google Drive. Nothing is changed, moved or imported.
- **Contradictions, with the quote.** For each topic you see what your documents
  say and where they contradict each other. A finding comes with the exact
  quote, or a note that nothing was found. Code checks every quote word for
  word against the source. If it is not
  there, it does not count.
- **Where you stand on each requirement.** With what matters most at the
  top, and what is left to do for each open item before the audit.
- **A person decides.** Lantri makes a proposal. You decide, the auditor
  confirms or disputes, and everything is in a log.

**Status: in development.** Lantri runs as a demo and has been tested on
sample documents of made-up organisations, not yet on customer documents.

<p class="cta-row"><a class="btn" href="mailto:mark@westerweel.work?subject=Lantri%3A%20keep%20me%20posted">Keep me posted</a></p>

## The platform

What Wordsworth, Lantri and my agents run on, and how I work with it. The
apps do not run on it: they are with a hosting provider.

## Ratatoskr — and the pattern behind it

Ratatoskr (formerly "Boomhuis") is the communication layer of my agent ecosystem: a
self-hosted [buzz](https://github.com/block/buzz) relay (Nostr protocol)
with channels where I and a handful of chat-native agents — builder,
reviewer, architect, marketing — collaborate asynchronously. Every identity
(human and agent) has its own keypair; everything is searchable and
auditable; reachable only over my own tailnet. Odin, the hub, also runs the
agent factory from it: writing proposals, building them in habitat and
deploying them to the homelab.
Code: [github.com/MWest2020/ratatoskr](https://github.com/MWest2020/ratatoskr).

The pattern: **separate the layers, give each layer one job.**

1. **Git is the truth.** Code, verdicts, and audit trails live in git. Chat
   messages are coordination and mirror — never authoritative state.
2. **Execution lives in a cage.** Agents that build code run as Kubernetes
   Jobs with deny-by-default allowlists per role
   ([habitat](https://github.com/MWest2020/habitat), MIT), with no
   access to the relay or to secrets. Communication and execution only meet
   through git.
3. **Knowledge has a hub.** One repo
   ([handbook](https://github.com/MWest2020/handbook)) is the inventory and
   entry point; documentation aggregates there, not in every chat again.
4. **Identity is a keypair, not an account name.** Agents are relay members
   with their own keys, roles, and channel permissions — adding, rotating,
   and revoking are ordinary, auditable operations.
5. **Soft advice, hard boundaries.** What an agent *should* do lives in
   conventions; what an agent *must not* do is enforced at the runtime
   boundary. (Why that distinction matters:
   [the shift-left session](/slides/claude-shift-left/), in Dutch.)

No platform bought, no SaaS: a relay, a cluster, a few repos, and strict
agreements. It doesn't scale to a thousand people — it only has to scale to
one human and a crew of agents.

## Homelab — the iron under everything

That platform sits on three mini PCs at home: a Kubernetes cluster built
by hand ("the hard way"), so that every part is understood rather than
inherited. The cluster is run through **GitOps**: Argo CD rolls out what is in
git, and what isn't in git doesn't exist. Secrets are encrypted in the repo
(SOPS) or kept out of git, never readable.

It runs PostgreSQL (CloudNativePG), an S3-compatible object store (SeaweedFS,
with Object Lock), a key vault (OpenBao), local models, and habitat's agents
as Kubernetes Jobs. Access goes through a tailnet; what must be public goes
through a tunnel, with no open ports. Every intervention has a runbook, and
an outage gets a write-up with the measured downtime.

- **Code and runbooks:** [github.com/MWest2020/homelab](https://github.com/MWest2020/homelab)

## netnl — measurable internet, in bulk

A command-line client for the **[Internet.nl](https://internet.nl) batch
API**: test a whole fleet of domains for IPv6, DNSSEC, RPKI, and TLS instead
of one domain per browser tab. Submit a host list, poll until the run
finishes (resumable after a closed laptop), and get the result as a diffable
table or JSON for pipelines. A GitHub Action ships with it, so your build
fails the moment your score drops — a CI gate on your own standards
compliance instead of a screenshot in an audit folder.

House rule: **measure your own hosts freely, someone else's only where the
measurement is one their operator already invites** — and then once, not in
a loop.

The batch API needs an account, and that is where nearly everyone gives up.
So there is now a full chain behind it: a self-hosted batch instance on a
VPS, reached over a tailnet, with a **facade** in the homelab in front of it
handling tenants, limits and an audit trail. Anyone who chips in for the
electricity gets a key mailed automatically; the webhook mints it, sends it
once, and stores it nowhere it could be read back.

It measures itself every morning, and the current standing is on the
[demo page](https://mwest2020.github.io/internetnl-cli-demo/) — including
the domain that comes off markedly worse. That number stays up on purpose:
the domain is deliberately closed to the public, and a scoreboard showing
nothing but green ticks measures nothing.

You can host it yourself, but it is a service, not a script. The
[four traps](https://github.com/MWest2020/internetnl-cli/blob/main/docs/how-to/self-hosting-pitfalls.md)
that cost me days are documented separately, including the one where the
official manual leaves you with an instance that cannot reach anything.

- **Code:** [github.com/MWest2020/internetnl-cli](https://github.com/MWest2020/internetnl-cli) (MIT)
- **Try it, no account needed:** [mwest2020.github.io/internetnl-cli-demo](https://mwest2020.github.io/internetnl-cli-demo/)
- **A key for the API:** [buy a coffee](https://buymeacoffee.com/mark.westerweel) from $2 — beta, best-effort, no SLA
