import 'package:flutter_test/flutter_test.dart';
import 'package:lastwave_desktop/features/updates/update_service.dart';

void main() {
  const hex =
      'ba68a798972d149acab1355e00355c1b6c10acaf18959cc817baaf81acc0fa1e';

  test('reads the sha256 digest GitHub publishes for an asset', () {
    final asset = AppReleaseAsset.fromJson({
      'name': 'lastwave_2.6.3_windows-x86_64-setup.exe',
      'browser_download_url': 'https://example.invalid/a.exe',
      'size': 1,
      'digest': 'sha256:${hex.toUpperCase()}',
    });
    expect(asset.sha256Hex, equals(hex));
  });

  test('no digest, a different algorithm, or a malformed value gives null',
      () {
    for (final digest in <Object?>[null, 'sha512:$hex', 'sha256:xyz', 42]) {
      final asset = AppReleaseAsset.fromJson({
        'name': 'a.exe',
        'browser_download_url': 'https://example.invalid/a.exe',
        'size': 1,
        'digest': ?digest,
      });
      expect(asset.sha256Hex, isNull, reason: '$digest');
    }
  });
}
