FROM alpine:3.25.0
RUN --mount=type=cache,target=/var/cache/apk \
    apk add cups cups-filters \
    && rm /etc/cups/cupsd.conf

COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod 0755 /usr/local/bin/entrypoint.sh
COPY cupsd.conf /etc/cups/cupsd.conf.docker

EXPOSE 631
VOLUME /etc/cups
VOLUME /var/spool/cups
ENV ADMIN_PASSWORD_FILE=""
ENV PASSWORD_FILE=""
ENTRYPOINT [ "/usr/local/bin/entrypoint.sh" ]