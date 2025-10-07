FROM registry.access.redhat.com/ubi10/ubi:latest@sha256:e2e6d908fbb30dd84ce0bcdf275130a72576bffcbf544d0d9813661870af8740

RUN dnf -y install python3-pip python3-devel gcc gcc-c++ make autoconf automake libtool cmake

WORKDIR /src/

COPY * .

RUN pip install -r requirements.in

WORKDIR /workdir

RUN \
  groupadd -g 1000 llm-compressor; \
  useradd -u 1000 -g llm-compressor -s /bin/sh -d /home/llm-compressor llm-compressor

RUN chown -R llm-compressor:llm-compressor /workdir

USER llm-compressor

LABEL name=llm-compressor \
      com.redhat.component=llm-compressor \
      summary="A rebuild of vllm-project/llm-compressor available at quay.io/konflux-ci/ai-sig/llm-compressor:latest" \
      description="A rebuild of vllm-project/llm-compressor available at quay.io/konflux-ci/ai-sig/llm-compressor:latest" \
      io.k8s.description="A rebuild of vllm-project/llm-compressor available at quay.io/konflux-ci/ai-sig/llm-compressor:latest" \
      io.k8s.display-name=llm-compressor \
      io.openshift.tags=llm-compressor \
      license="ASL 2.0"

ENTRYPOINT ["/usr/bin/llm-compressor"]
