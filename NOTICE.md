# Changes to Medusa in this image

This is Medusa 1.0.27 as linuxserver.io's image `lscr.io/linuxserver/medusa:v1.0.27-ls300`
ships it, modified by lemonfiber on 2026-11-29 with `fetch-nzb.patch`:

- `medusa/search/core.py`: a Newznab release sent to SABnzbd or NZBGet is fetched by Medusa
  itself and handed to the client as the NZB file. A release whose NZB cannot be fetched is
  not sent.
- `medusa/history.py`: the id the client answers with for such a release is kept, so Medusa
  follows the job as it follows one sent by its address.

Medusa, and this modified version of it, is licensed under the GNU General Public License,
version 3 only: see `COPYING.txt` beside this file. The Dockerfile and the patch this image
is built from are at <https://github.com/lemonfiber/lemonfiber-medusa>.
