import 'package:econoris_app/utils/server_url.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('normalizeServerUrl', () {
    test('removes the spaces around the address', () {
      expect(
        normalizeServerUrl('  https://api.example.com  '),
        'https://api.example.com',
      );
    });

    test('removes the slashes at the end', () {
      expect(
        normalizeServerUrl('https://api.example.com//'),
        'https://api.example.com',
      );
      expect(
        normalizeServerUrl('https://example.com/econoris/'),
        'https://example.com/econoris',
      );
    });
  });

  group('serverUrlError', () {
    test('accepts an https address, with a port or a path', () {
      expect(serverUrlError('https://api.example.com'), isNull);
      expect(serverUrlError('https://api.example.com:8443'), isNull);
      expect(serverUrlError('https://example.com/econoris/'), isNull);
    });

    test('refuses an empty address', () {
      expect(serverUrlError('   '), isNotNull);
    });

    test('refuses an address without scheme or host', () {
      expect(serverUrlError('api.example.com'), isNotNull);
      expect(serverUrlError('https://'), isNotNull);
    });

    test('refuses an address that is not https', () {
      expect(serverUrlError('http://api.example.com'), isNotNull);
      expect(serverUrlError('ftp://api.example.com'), isNotNull);
    });

    test('refuses a query, a fragment or credentials', () {
      expect(serverUrlError('https://api.example.com?x=1'), isNotNull);
      expect(serverUrlError('https://api.example.com#top'), isNotNull);
      expect(serverUrlError('https://user:pass@api.example.com'), isNotNull);
    });
  });
}
