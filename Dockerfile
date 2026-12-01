FROM golang:1.27.4-bookworm@sha256:ce59b41415e2524ae99926fe1f37ce48ba8c194dcbd2a56a65436cdcefa2bd34 AS builder

COPY . /go/src/github.com/ohauer/k8s-yaml-splitter
WORKDIR /go/src/github.com/ohauer/k8s-yaml-splitter
RUN go mod tidy && make build

FROM scratch
COPY --from=builder /go/src/github.com/ohauer/k8s-yaml-splitter/bin/k8s-yaml-splitter-linux-amd64 /k8s-yaml-splitter
USER 65534:65534
ENTRYPOINT ["/k8s-yaml-splitter"]
CMD ["-h"]
