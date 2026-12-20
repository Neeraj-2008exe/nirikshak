/// Computes exponential reconnect backoff: 1 s, 2 s, 4 s, 8 s, max 15 s.
Duration backoffDelay(int attempt) {
  final safeAttempt = attempt < 0 ? 0 : attempt;
  final cappedShift = safeAttempt > 4 ? 4 : safeAttempt;
  final seconds = 1 << cappedShift;
  return Duration(seconds: seconds > 15 ? 15 : seconds);
}
