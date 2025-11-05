FROM python:3.9-alpine

RUN apk add --no-cache \
    openssh-client \
    sshpass \
    git \
    curl \
    rsync \
    && pip install --no-cache-dir \
    ansible \
    docker \
    requests

RUN ansible-galaxy collection install community.docker

WORKDIR /ansible

ENTRYPOINT ["ansible-playbook"]