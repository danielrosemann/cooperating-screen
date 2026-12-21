// Producer: call after connection established, opt-in only.
void connectionEstablished(String latencyBucket) {
  // Wiring point: forward to Telemetry service when opt-in enabled
  // in settings. Buckets only, no device names or IPs.
}
