import 'telemetry.dart';
// Real forwarding, opt-in only. Call after connection established.
final _t = Telemetry(app: 'cooperating-screen', version: 'dev', optIn: false);
void connectionEstablished(String latencyBucket) {
  try { if (_t.connection('unknown', latencyBucket, false)) _t.flush(); } catch (_) {}
}
