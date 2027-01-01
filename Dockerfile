FROM golang:1.27.5-bookworm@sha256:d545147393d9f53226bb60624f0f53a6173493c9d3eb456ec800e15b9152036e AS builder

COPY . /go/src/github.com/ohauer/k8s-yaml-splitter
WORKDIR /go/src/github.com/ohauer/k8s-yaml-splitter
RUN go mod tidy && make build

FROM scratch
COPY --from=builder /go/src/github.com/ohauer/k8s-yaml-splitter/bin/k8s-yaml-splitter-linux-amd64 /k8s-yaml-splitter
USER 65534:65534
ENTRYPOINT ["/k8s-yaml-splitter"]
CMD ["-h"]
