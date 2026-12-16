FROM python:3.13-slim-bookworm@sha256:f0fa218d5b06f9b9235024fa061cde2cb141f726de52134471053d2d9b5324a3
RUN apt-get update \
    && apt-get install -y --no-install-recommends bash openssl \
    && rm -rf /var/lib/apt/lists/* \
    && bash --version \
    && openssl version | grep '^OpenSSL 3\.' \
    && python3 -c 'import ssl; assert ssl.HAS_TLSv1_3'
WORKDIR /mesa
COPY *.py *.sh ./
USER 65534:65534
CMD ["bash"]
