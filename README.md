# lemonfiber-medusa

The image of the offered television curator in a [lemonfiber](https://github.com/lemonfiber/lemonfiber)
stack: Medusa, fetching the NZB of a release it grabs itself and handing its download
client the file. Medusa's own image hands SABnzbd or NZBGet the address of a Newznab
release on the indexer, so the download client has to reach the indexer to fetch it. In a
stack nothing joins a download client to an indexer. Here Medusa fetches the NZB through
the indexer it already reaches and sends the client the file, as Sonarr does, so the
download client reaches no indexer. Medusa follows the job by the id the client answers
with, as it does for a job sent by its address. A release whose NZB cannot be fetched is
not sent.

This repository builds `ghcr.io/lemonfiber/medusa`. You do not run it yourself:
[`lemonfiber-plugins/medusa`](https://github.com/lemonfiber-plugins/medusa) runs it as the upstream its
adapter speaks lemonfiber's `library.curate` and `indexer.pull` contracts for, and pins it
by digest.

## What is here

| Path | What it is |
| --- | --- |
| `Dockerfile` | The image, from Medusa's own pinned by tag and digest, starting Medusa itself as uid and gid 1000 unless it is run as another user |
| `fetch-nzb.patch` | The change to Medusa's `medusa/search/core.py` and `medusa/history.py`, applied with `patch --forward` in a build stage, so a Medusa whose code it no longer fits fails the build |
| `NOTICE.md` | What the image changes in Medusa, copied into the image beside Medusa's own licence |

## How it is published

Every commit on `main` that changes what the image is built from builds `linux/amd64`
and `linux/arm64` under one index, tagged `main-<commit>`, and moves `lemonfiber-plugins/medusa`'s pin
to it on a pull request there. The release train never tags this repository:
`lemonfiber-plugins/medusa`'s release pins the image its `main` holds. The specification has the
details: [`30-repos/lemonfiber-medusa.md`](https://github.com/lemonfiber/spec/blob/main/30-repos/lemonfiber-medusa.md).

## Contributing and security

Read the [contributing guide](https://github.com/lemonfiber/spec/blob/main/50-governance/contributing.md)
before opening a pull request. Report a vulnerability as the
[security policy](https://github.com/lemonfiber/.github/blob/main/SECURITY.md)
describes, not in a public issue.

## Licence

Medusa is under the [GNU General Public License, version 3 only](LICENSE), and so is this
repository and the image it builds: the patch is a modification of Medusa. A contribution
here ships under that licence.
