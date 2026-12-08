import 'package:flutter/services.dart';

import 'deep_link.dart';
import 'deep_link_options.dart';

/// Dart facade over the canonical native iOS and Android Lemon DeepLink SDKs.
///
/// This package defines the stable platform-channel contract. Native plugin
/// adapters are added when the Swift Package/CocoaPod and Android Maven
/// artifacts are published; no matching or networking logic lives in Dart.
class LemonDeepLink {
  LemonDeepLink({
    MethodChannel? methodChannel,
    EventChannel? eventChannel,
  })  : _methods = methodChannel ??
            const MethodChannel('co.lemonsquared.deeplink/methods'),
        _events = eventChannel ??
            const EventChannel('co.lemonsquared.deeplink/events');

  final MethodChannel _methods;
  final EventChannel _events;

  Future<bool> initialize(DeepLinkOptions options) async {
    return await _methods.invokeMethod<bool>(
          'initialize',
          options.toMap(),
        ) ??
        false;
  }

  /// Starts installation registration and deferred matching asynchronously.
  Future<void> start() => _methods.invokeMethod<void>('start');

  /// Returns the initial link at most once, or null when there is no link.
  Future<DeepLink?> getInitialLink() async {
    final value = await _methods.invokeMapMethod<Object?, Object?>(
      'getInitialLink',
    );
    return value == null ? null : DeepLink.fromMap(value);
  }

  /// Forward a URL received by the host app's lifecycle integration.
  Future<DeepLink?> handleUrl(String url) async {
    final value = await _methods.invokeMapMethod<Object?, Object?>(
      'handleUrl',
      {'url': url},
    );
    return value == null ? null : DeepLink.fromMap(value);
  }

  Stream<DeepLink> get onLink => _events
      .receiveBroadcastStream()
      .map((event) => DeepLink.fromMap(
            Map<Object?, Object?>.from(event as Map),
          ));

  Future<void> track(
    String name, {
    Map<String, Object?> properties = const {},
  }) =>
      _methods.invokeMethod<void>('track', {
        'name': name,
        'properties': properties,
      });
}
