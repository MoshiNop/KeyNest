/// Shared network timeouts for cloud storage back ends.
///
/// A stalled socket otherwise never completes, which keeps the per-vault sync
/// lock held forever and blocks every later sync of that vault.
library;

import 'dart:async';

/// Timeout for small request/response exchanges (metadata, listings, OAuth
/// token calls).
const Duration cloudMetadataTimeout = Duration(seconds: 30);

/// Lower bound for a request that carries a file body in either direction.
const Duration cloudTransferBaseTimeout = Duration(seconds: 60);

/// Upper bound for any single transfer request.
const Duration cloudTransferMaxTimeout = Duration(minutes: 10);

/// Timeout for an upload or download of [payloadBytes] bytes: 60 s plus one
/// second per 50 KB, capped at [cloudTransferMaxTimeout].
///
/// When the size is not known in advance (a download without metadata at
/// hand) the cap is used, so that a large vault on a slow link is not cut off.
Duration cloudTransferTimeout([int? payloadBytes]) {
  if (payloadBytes == null || payloadBytes < 0) {
    return cloudTransferMaxTimeout;
  }
  final scaled =
      cloudTransferBaseTimeout + Duration(seconds: payloadBytes ~/ (50 * 1024));
  return scaled > cloudTransferMaxTimeout ? cloudTransferMaxTimeout : scaled;
}

/// Applies a cloud request timeout with a readable error message.
extension CloudRequestTimeout<T> on Future<T> {
  /// Fails with a [TimeoutException] naming [service] when this future does
  /// not complete within [limit].
  Future<T> withCloudTimeout(Duration limit, String service) => timeout(
    limit,
    onTimeout: () =>
        throw TimeoutException('Connection to $service timed out.', limit),
  );
}
