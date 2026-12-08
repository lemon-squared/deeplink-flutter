class DeepLink {
  const DeepLink({
    required this.id,
    required this.url,
    required this.pathname,
    required this.params,
    required this.metadata,
    required this.matchType,
    this.campaign,
    this.linkId,
    this.clickId,
  });

  final String id;
  final String url;
  final String pathname;
  final Map<String, Object?> params;
  final Map<String, Object?> metadata;
  final Map<String, Object?>? campaign;
  final String matchType;
  final String? linkId;
  final String? clickId;

  factory DeepLink.fromMap(Map<Object?, Object?> value) {
    Map<String, Object?> mapField(String key) {
      final raw = value[key];
      if (raw is Map) return Map<String, Object?>.from(raw);
      return const {};
    }

    final campaignValue = value['campaign'];
    return DeepLink(
      id: value['id'] as String,
      url: value['url'] as String,
      pathname: value['pathname'] as String,
      params: mapField('params'),
      metadata: mapField('metadata'),
      campaign: campaignValue is Map
          ? Map<String, Object?>.from(campaignValue)
          : null,
      matchType: value['matchType'] as String,
      linkId: value['linkId'] as String?,
      clickId: value['clickId'] as String?,
    );
  }

  Map<String, Object?> toMap() => {
        'id': id,
        'url': url,
        'pathname': pathname,
        'params': params,
        'metadata': metadata,
        if (campaign != null) 'campaign': campaign,
        'matchType': matchType,
        if (linkId != null) 'linkId': linkId,
        if (clickId != null) 'clickId': clickId,
      };
}
