ARG BUILD_FROM
FROM ${BUILD_FROM}

ARG PRINTX_APP_REF
RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      libpappl-dev pkg-config build-essential git ca-certificates \
      avahi-daemon dbus jq nginx-light \
 && git init /tmp/app \
 && git -C /tmp/app fetch --depth 1 https://github.com/theNorr/printx-printer-app "${PRINTX_APP_REF}" \
 && git -C /tmp/app checkout FETCH_HEAD \
 && make -C /tmp/app \
 && make -C /tmp/app test \
 && make -C /tmp/app install PREFIX=/usr \
 && apt-get purge -y build-essential git \
 && apt-get autoremove -y \
 && rm -rf /tmp/app /var/lib/apt/lists/*

COPY avahi-daemon.conf /etc/avahi/avahi-daemon.conf
COPY nginx.conf /etc/printx-nginx.conf
COPY run.sh /run.sh
RUN chmod a+x /run.sh

CMD [ "/run.sh" ]
