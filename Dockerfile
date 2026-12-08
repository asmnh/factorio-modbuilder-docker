FROM alpine:latest

RUN apk add --no-cache ca-certificates python3 py3-pip py3-setuptools zip
RUN if [ ! -e /usr/bin/pip ]; then ln -s pip3 /usr/bin/pip; fi
RUN if [ ! -e /usr/bin/python ]; then ln -s python3 /usr/bin/python; fi

ENV MOD_NAME=test_mod
ENV MOD_VERSION=0.1.0
ENV BUILD_ZIP=

RUN mkdir /code /build /target
WORKDIR /build
ADD src /build/
VOLUME /code /target
RUN chmod +x /build/build.sh
CMD /build/build.sh