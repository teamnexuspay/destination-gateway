# destination-gateway

The destination-gateway runs the `run.Destination` gateway from NexusPay. It handles Destination IPS endpoints, deliveries, and 60-second payment timers. The deployed listener uses port 8444, and `X-Demo-Mode` is carried through the gateway.

Profiles are `local`, `mock`, `demo`, and `prod`. The `demo` and `prod` profiles use YugabyteDB.

Run locally with:

```sh
go run ./cmd/destination-gateway -config config/gateway.example.json
```

Build with `make build` or the Dockerfile. CI uses `config/gateway-ci.json`; deployment manifests and the buildspec are in `k8s/destination-gateway/` and `buildspec.yml`.

## Timers

This service is the only NexusPay gateway that runs the 60-second payment timers. The `nexuspay-platform` and `source-gateway` services must use `"timerOwner": "none"` so timer ownership remains exclusive to `destination-gateway`.
