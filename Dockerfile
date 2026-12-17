FROM enchduck/axon:1.0.0-rc.6
RUN apk update && \
    apk upgrade zlib && \
    rm -rf /var/cache/apk/*
USER 10014
