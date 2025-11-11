FROM alpine:latest

RUN apk update && apk add --no-cache containerd nerdctl \
    && ln -s $(which nerdctl) /usr/bin/docker

ENV CONTAINERD_SNAPSHOTTER=native

ENTRYPOINT [ "containerd" ]