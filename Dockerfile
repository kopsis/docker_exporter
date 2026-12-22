FROM golang:1.27-alpine3.25 AS build
WORKDIR /app
COPY go.mod go.sum ./
RUN go mod download
COPY *.go ./
RUN CGO_ENABLED=0 go build -trimpath -ldflags="-s -w" -o docker_exporter .

FROM alpine:3.25 AS runtime
WORKDIR /app
COPY --from=build /app/docker_exporter .

ENTRYPOINT ["./docker_exporter"]
