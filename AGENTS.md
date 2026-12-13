# AGENTS.md — lemonfiber-medusa

> **Start at the roadmap and board on [lemonfiber.app](https://lemonfiber.app),
> rendered from the report of where every unreleased version stands. Then the
> rules** every repository shares:
> [working in the repositories](https://github.com/lemonfiber/spec/blob/main/50-governance/working-in-the-repositories.md)
> and [the rules for agents](https://github.com/lemonfiber/spec/blob/main/50-governance/ai-contributors.md).
> This file holds only what is true of this repository.

## What this repo is

The image of the offered television curator: `ghcr.io/lemonfiber/medusa`, which
`lemonfiber-plugins/medusa` runs as its upstream (`OPS-R93`). See the spec:
[`30-repos/lemonfiber-medusa.md`](https://github.com/lemonfiber/spec/blob/main/30-repos/lemonfiber-medusa.md).

## The rules you cannot break

- **Medusa hands its download client the file, never the address.** `fetch-nzb.patch`
  has Medusa fetch the NZB of a Newznab release bound for SABnzbd or NZBGet through its
  provider and send it as the file, and refuse the snatch where nothing came back, so the
  client never needs to reach an indexer. The id the client answers with is kept in
  Medusa's history, so its download handler follows the job. Nothing here hands a client
  an indexer's address again.
- **The patch is applied with `patch --forward --fuzz=0` in a build stage.** A Medusa bump
  whose code the patch no longer fits fails the build: refresh the patch against the new
  release's files, never loosen the apply. The final image takes only the files the patch
  names from that stage.
- **GPL-3.0-only, as Medusa.** The patch is a modification of Medusa, so this repository
  and the image are under Medusa's licence. `NOTICE.md` names every file the patch changes
  and the date it was changed, and goes into the image beside Medusa's `COPYING.txt`:
  change it with the patch.
- **Every base image is pinned by tag and digest** (ADR-0025). The last `FROM` is Medusa's,
  and its tag is the `built_on.release` `lemonfiber-plugins/medusa`'s manifest declares.
- **The manifest is `lemonfiber-plugins/medusa`'s.** Its posture, its recordings and its adapter live
  there, and a change here is proved against that manifest's `main`.
- **No Python of our own here.** Every check is spec's shared workflows'.
