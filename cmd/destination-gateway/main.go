// SPDX-License-Identifier: Apache-2.0

// Command destination-gateway runs the NexusPay destination-gateway.
package main

import "github.com/teamnexuspay/destination-gateway/internal/gateway/run"

func main() { run.Main(run.Destination) }
