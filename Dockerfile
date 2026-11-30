FROM python:alpine

ARG MOLECULE_VERSION
LABEL org.opencontainers.image.version=$MOLECULE_VERSION
LABEL org.opencontainers.image.source=https://github.com/its-me/image.molecule
LABEL org.opencontainers.image.title="molecule"
LABEL org.opencontainers.image.description="Testing framework for Ansible roles, playbooks and collections"
LABEL org.opencontainers.image.licenses="MIT"
LABEL org.opencontainers.image.authors="Sergey Kanafyev <sergeykanafyev@gmail.com>"

ENV PIP_DISABLE_PIP_VERSION_CHECK=1 \
    PIP_ROOT_USER_ACTION=ignore

RUN apk upgrade --no-cache \
 && apk add --no-cache git openssh-client docker-cli

RUN pip install --no-cache-dir "molecule==${MOLECULE_VERSION}" "molecule-plugins[docker]"

RUN molecule --version

ENTRYPOINT ["molecule"]
