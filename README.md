# Lemon DeepLink Flutter SDK

Flutter API facade for Lemon DeepLink, designed to bridge the canonical native iOS Swift and Android Kotlin SDKs through platform channels.

Navigation remains the responsibility of the host Flutter application.

## Dart API

```dart
import 'package:lemonsquared_deeplink/lemonsquared_deeplink.dart';

final deepLink = LemonDeepLink();

await deepLink.initialize(const DeepLinkOptions(
  apiBaseUrl: 'https://api.example.com',
  publishableKey: 'YOUR_PUBLISHABLE_KEY',
  customSchemes: ['myapp'],
));

deepLink.onLink.listen((link) {
  // Navigate using your app's router.
});

await deepLink.start();

final initialLink = await deepLink.getInitialLink();
// Forward incoming URLs from the host app's lifecycle integration:
final link = await deepLink.handleUrl(incomingUrl);
```

## Package

- Package: `lemonsquared_deeplink`
- Dart 3.3+, Flutter 3.19+

## Status

The typed Dart API, data models and platform-channel contract are defined and tested. Native plugin adapters are gated on distributable Swift and Kotlin SDK artifacts. See [the native adapter contract](docs/native-adapter-contract.md). This repository does not yet claim a fully installable plugin.
