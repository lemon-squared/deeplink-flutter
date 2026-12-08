import 'package:flutter_test/flutter_test.dart';
import 'package:lemonsquared_deeplink/lemonsquared_deeplink.dart';

void main() {
  group('DeepLink', () {
    test('decodes a native link payload', () {
      final link = DeepLink.fromMap({
        'id': 'link_123',
        'url': 'https://shop.example/products/42?ref=email',
        'pathname': '/products/42',
        'params': {'ref': 'email', 'tag': ['one', 'two']},
        'metadata': {'surface': 'campaign'},
        'campaign': {'source': 'newsletter'},
        'matchType': 'best_effort',
        'linkId': 'link_123',
        'clickId': 'click_456',
      });

      expect(link.id, 'link_123');
      expect(link.pathname, '/products/42');
      expect(link.params['ref'], 'email');
      expect(link.params['tag'], ['one', 'two']);
      expect(link.campaign?['source'], 'newsletter');
      expect(link.matchType, 'best_effort');
    });

    test('serializes optional fields only when present', () {
      const link = DeepLink(
        id: 'link_1',
        url: 'https://example.com/',
        pathname: '/',
        params: {},
        metadata: {},
        matchType: 'direct',
      );

      final map = link.toMap();
      expect(map['id'], 'link_1');
      expect(map.containsKey('campaign'), isFalse);
      expect(map.containsKey('clickId'), isFalse);
    });
  });

  test('options serialize native SDK configuration', () {
    const options = DeepLinkOptions(
      apiBaseUrl: 'https://api.example.com',
      publishableKey: 'test_key',
      customSchemes: ['myapp'],
    );

    expect(options.toMap()['apiBaseUrl'], 'https://api.example.com');
    expect(options.toMap()['customSchemes'], ['myapp']);
    expect(options.toMap()['shouldUseClipboard'], isTrue);
  });
}
