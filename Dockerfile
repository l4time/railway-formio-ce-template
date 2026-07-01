FROM formio/formio:4.7.1

COPY start.sh /usr/local/bin/railway-formio-start
RUN chmod +x /usr/local/bin/railway-formio-start

ENTRYPOINT ["/usr/local/bin/railway-formio-start"]
