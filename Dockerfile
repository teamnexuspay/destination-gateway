FROM golang:1.26.11 AS build
WORKDIR /src
COPY go.mod go.sum ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 go build -trimpath -ldflags="-s -w" -o /out/destination-gateway ./cmd/destination-gateway

FROM gcr.io/distroless/static-debian12:nonroot AS operations
COPY --from=build /out/destination-gateway /app
ENV NEXUSPAY_PROFILE=demo
EXPOSE 8444
ENTRYPOINT ["/app"]
CMD ["-config", "/etc/nexuspay/platform.json"]
