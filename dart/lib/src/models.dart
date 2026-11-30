/// Response models for the SQL Explainer API.

/// API Response wrapper.
class SqlexplainerResponse {
  final String status;
  final dynamic error;
  final SqlexplainerData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  SqlexplainerResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory SqlexplainerResponse.fromJson(Map<String, dynamic> json) => SqlexplainerResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? SqlexplainerData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the SQL Explainer API.

class SqlexplainerData {
  String? explanation;
  String? operation;
  List<String>? tables;
  String? complexity;

  SqlexplainerData({
    this.explanation,
    this.operation,
    this.tables,
    this.complexity,
  });

  factory SqlexplainerData.fromJson(Map<String, dynamic> json) => SqlexplainerData(
      explanation: json['explanation'],
      operation: json['operation'],
      tables: (json['tables'] as List?)?.cast<String>(),
      complexity: json['complexity'],
    );
}

class SqlexplainerRequest {
  String query;
  String? detail;

  SqlexplainerRequest({
    required this.query,
    this.detail,
  });

  Map<String, dynamic> toJson() => {
      'query': query,
      if (detail != null) 'detail': detail,
    };
}
