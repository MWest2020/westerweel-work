---
title: "Site reliability"
summary: "My work as a Site Reliability Engineer: SLOs that start with the customer, cutting toil, Kubernetes and GitOps. Plus workshops and talks."
description: "My work as a Site Reliability Engineer: SLOs that start with the customer, cutting toil, Kubernetes and GitOps. Plus workshops and talks."
translationKey: "services"
ShowReadingTime: false
---

I'm a Site Reliability Engineer at Schiphol Airport. I'm also available for
workshops and talks about the craft, and by arrangement for a well-defined
project. This is what I work on; what you can
ask me for is under [how I work and packages](/en/approach/).

## What I look at

- **SLOs that start with the customer.** First what the customer notices,
  then what the server measures.
- **Cutting toil.** Manual work that keeps coming back and produces
  nothing: measure it, automate it or drop it.
- **Complex systems.** An outage rarely has one cause. I write down what
  happened and how long it lasted, without blaming anyone.
- **Kubernetes and GitOps.** Argo CD rolls out what is in git. What is not in
  git does not exist.
- **Runbooks.** One per manual intervention, so the second time does not depend on
  my memory.

## Proof: my own platform

At home I run a Kubernetes cluster on three mini PCs, built by hand and
managed with GitOps. My own projects run on it, with PostgreSQL, an object store
and a key vault. Every manual intervention has a runbook, and an outage gets a
report with the measured downtime. The code and the runbooks are public: see
[Homelab](/en/projects/#homelab--the-iron-under-everything) on the projects
page.

I discuss what I read about the craft in the [book club](/en/bookclub/):
Becoming SRE, Platform Engineering and Observability Engineering, with a deck
per book.

## Workshops and talks

I'm available for workshops, dev sessions and talks, in Dutch or English.

- [Workshops](/en/workshops/): slide decks that open in your browser.
- [Speaker](/en/speaker/): format and language per talk, and a bio to copy.

## Earlier work

Before I started at Schiphol I spent years doing platform work for Dutch
organisations. The knowledge is still there, and what I wrote about it
stays online (the full old page is on [earlier on this site](/en/earlier/#services)):

- **Your own platform.** Setting up or taking over Kubernetes, migrations
  between managed and your own hardware, GitOps with Argo CD, Proxmox for
  when Kubernetes is too much.
- **ISO 27001 where the documentation matches actual practice.** The proof: from
  63 findings to zero, in
  [Documentation that lies is worse than no documentation](/en/posts/2026-07-14-living-documentation-with-gates-and-agents/).
- **AI agents in operations.** An agent starts at the knowledge base, and
  what it must not do is enforced with hooks, permissions and CI. See
  [Context is everything](/en/posts/2026-11-04-context-is-everything/).
- **Funding.** MIT applications, Innovation Budget Digital Government and
  WBSO (Dutch innovation and R&D schemes), including the technical justification.

## Contact

A workshop or a talk? Email
[mark@westerweel.work](mailto:mark@westerweel.work) with the date, the event
and the audience. A well-defined project on SRE or a platform is
possible too, by arrangement.
