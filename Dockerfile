# Medusa, fetching the NZB of a release it grabs itself and handing SABnzbd or NZBGet the
# file: fetch-nzb.patch, applied with patch --forward, fails this build wherever Medusa's
# code no longer fits it. NOTICE.md tells what is changed, in the image beside Medusa.

FROM lscr.io/linuxserver/medusa:v1.0.27-ls300@sha256:b1fbd7a9eb699eed4873b9d8325bbff2981d673e26935093c0f8a4c12dca9de0 AS upstream

FROM alpine:3.24.4@sha256:f59abe656b692d901e184be3445e084786602108599d2a51d229c0f5a48c71bf AS patched
RUN apk add --no-cache patch
COPY --from=upstream /app/medusa/medusa /app/medusa/medusa
COPY fetch-nzb.patch /fetch-nzb.patch
WORKDIR /app/medusa
RUN patch -p1 --forward --fuzz=0 --no-backup-if-mismatch < /fetch-nzb.patch \
 && mkdir /patched \
 && sed -n 's|^+++ b/||p' /fetch-nzb.patch | tar -cf - -T - | tar -C /patched -xf -

FROM lscr.io/linuxserver/medusa:v1.0.27-ls300@sha256:b1fbd7a9eb699eed4873b9d8325bbff2981d673e26935093c0f8a4c12dca9de0
COPY --from=patched /patched/ /app/medusa/
COPY NOTICE.md /app/medusa/NOTICE.md
RUN ln -s /config/Session.cfg /app/medusa/Session.cfg
ENV MEDUSA_COMMIT_BRANCH=master
ENTRYPOINT ["/bin/sh", "-c", "if [ \"$(id -u)\" -eq 0 ]; then exec /init; fi; exec python3 /app/medusa/start.py --nolaunch --datadir /config"]
