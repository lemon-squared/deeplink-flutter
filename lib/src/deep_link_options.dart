class DeepLinkOptions {
  const DeepLinkOptions({
    required this.apiBaseUrl,
    required this.publishableKey,
    this.customSchemes = const [],
    this.shouldUseClipboard = true,
    this.sdkVersion = '0.1.0',
    this.appVersion,
  });

  final String apiBaseUrl;
  final String publishableKey;
  final List<String> customSchemes;
  final bool shouldUseClipboard;
  final String sdkVersion;
  final String? appVersion;

  Map<String, Object?> toMap() => {
        'apiBaseUrl': apiBaseUrl,
        'publishableKey': publishableKey,
        'customSchemes': customSchemes,
        'shouldUseClipboard': shouldUseClipboard,
        'sdkVersion': sdkVersion,
        if (appVersion != null) 'appVersion': appVersion,
      };
}
