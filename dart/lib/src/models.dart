/// Response models for the Company Patent Portfolio API.

/// API Response wrapper.
class PatentportfolioResponse {
  final String status;
  final dynamic error;
  final PatentportfolioData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  PatentportfolioResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory PatentportfolioResponse.fromJson(Map<String, dynamic> json) => PatentportfolioResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? PatentportfolioData.fromJson(json['data']) : null,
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

/// Response data for the Company Patent Portfolio API.

class PatentportfolioData {
  String? company;
  String? query;
  bool? exactMatch;
  String? assigneeType;
  String? country;
  num? totalPatents;
  num? patentsLast5Years;
  String? firstPatentDate;
  String? latestPatentDate;
  Map<String, num>? patentsByYear;
  List<PatentportfolioDataToptechnologiesItem>? topTechnologies;
  List<PatentportfolioDataTopinventorsItem>? topInventors;
  List<PatentportfolioDataMostcitedItem>? mostCited;
  List<PatentportfolioDataRecentpatentsItem>? recentPatents;
  List<PatentportfolioDataOthermatchesItem>? otherMatches;
  PatentportfolioDataDataasof? dataAsOf;

  PatentportfolioData({
    this.company,
    this.query,
    this.exactMatch,
    this.assigneeType,
    this.country,
    this.totalPatents,
    this.patentsLast5Years,
    this.firstPatentDate,
    this.latestPatentDate,
    this.patentsByYear,
    this.topTechnologies,
    this.topInventors,
    this.mostCited,
    this.recentPatents,
    this.otherMatches,
    this.dataAsOf,
  });

  factory PatentportfolioData.fromJson(Map<String, dynamic> json) => PatentportfolioData(
      company: json['company'],
      query: json['query'],
      exactMatch: json['exactMatch'],
      assigneeType: json['assigneeType'],
      country: json['country'],
      totalPatents: json['totalPatents'],
      patentsLast5Years: json['patentsLast5Years'],
      firstPatentDate: json['firstPatentDate'],
      latestPatentDate: json['latestPatentDate'],
      patentsByYear: json['patentsByYear'] == null ? null : (json['patentsByYear'] as Map).map((k0, e0) => MapEntry(k0 as String, e0 as num)),
      topTechnologies: (json['topTechnologies'] as List?)?.map((e) => PatentportfolioDataToptechnologiesItem.fromJson(e)).toList(),
      topInventors: (json['topInventors'] as List?)?.map((e) => PatentportfolioDataTopinventorsItem.fromJson(e)).toList(),
      mostCited: (json['mostCited'] as List?)?.map((e) => PatentportfolioDataMostcitedItem.fromJson(e)).toList(),
      recentPatents: (json['recentPatents'] as List?)?.map((e) => PatentportfolioDataRecentpatentsItem.fromJson(e)).toList(),
      otherMatches: (json['otherMatches'] as List?)?.map((e) => PatentportfolioDataOthermatchesItem.fromJson(e)).toList(),
      dataAsOf: json['dataAsOf'] != null ? PatentportfolioDataDataasof.fromJson(json['dataAsOf']) : null,
    );
}

class PatentportfolioDataToptechnologiesItem {
  String? cpc;
  String? title;
  num? patents;

  PatentportfolioDataToptechnologiesItem({
    this.cpc,
    this.title,
    this.patents,
  });

  factory PatentportfolioDataToptechnologiesItem.fromJson(Map<String, dynamic> json) => PatentportfolioDataToptechnologiesItem(
      cpc: json['cpc'],
      title: json['title'],
      patents: json['patents'],
    );
}

class PatentportfolioDataTopinventorsItem {
  String? name;
  num? patents;

  PatentportfolioDataTopinventorsItem({
    this.name,
    this.patents,
  });

  factory PatentportfolioDataTopinventorsItem.fromJson(Map<String, dynamic> json) => PatentportfolioDataTopinventorsItem(
      name: json['name'],
      patents: json['patents'],
    );
}

class PatentportfolioDataMostcitedItem {
  String? patentNumber;
  String? title;
  String? grantDate;
  num? citedByCount;

  PatentportfolioDataMostcitedItem({
    this.patentNumber,
    this.title,
    this.grantDate,
    this.citedByCount,
  });

  factory PatentportfolioDataMostcitedItem.fromJson(Map<String, dynamic> json) => PatentportfolioDataMostcitedItem(
      patentNumber: json['patentNumber'],
      title: json['title'],
      grantDate: json['grantDate'],
      citedByCount: json['citedByCount'],
    );
}

class PatentportfolioDataRecentpatentsItem {
  String? patentNumber;
  String? title;
  String? grantDate;

  PatentportfolioDataRecentpatentsItem({
    this.patentNumber,
    this.title,
    this.grantDate,
  });

  factory PatentportfolioDataRecentpatentsItem.fromJson(Map<String, dynamic> json) => PatentportfolioDataRecentpatentsItem(
      patentNumber: json['patentNumber'],
      title: json['title'],
      grantDate: json['grantDate'],
    );
}

class PatentportfolioDataOthermatchesItem {
  String? name;
  num? patents;

  PatentportfolioDataOthermatchesItem({
    this.name,
    this.patents,
  });

  factory PatentportfolioDataOthermatchesItem.fromJson(Map<String, dynamic> json) => PatentportfolioDataOthermatchesItem(
      name: json['name'],
      patents: json['patents'],
    );
}

class PatentportfolioDataDataasof {
  String? patents;
  String? maintenanceFees;

  PatentportfolioDataDataasof({
    this.patents,
    this.maintenanceFees,
  });

  factory PatentportfolioDataDataasof.fromJson(Map<String, dynamic> json) => PatentportfolioDataDataasof(
      patents: json['patents'],
      maintenanceFees: json['maintenanceFees'],
    );
}

class PatentportfolioRequest {
  String company;

  PatentportfolioRequest({
    required this.company,
  });

  Map<String, dynamic> toJson() => {
      'company': company,
    };
}
