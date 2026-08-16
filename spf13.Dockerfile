FROM golang:1.26.0-bookworm
WORKDIR /workspace
COPY . .
RUN go build ./...
CMD ["go", "test", "./..."]
