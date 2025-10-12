class IPOModel {
  final String companyId;
  final String name;
  final String details;
  final String priceRange;
  final String gmp;
  final String subscription;
  final String date;
  final String type;
  final String startDate;
  final bool isMainBoard;

  IPOModel({
    required this.companyId,
    required this.name,
    required this.details,
    required this.priceRange,
    required this.gmp,
    required this.subscription,
    required this.date,
    required this.type,
    required this.startDate,
    required this.isMainBoard,
  });

  String get cleanName {
    String n = name.replaceAll('(MAINBOARD)', '').replaceAll('(BSE SME)', '').trim();
    return n;
  }

  factory IPOModel.fromJson(Map<String, dynamic> json) {
    final name = json['name'] ?? 'Unknown IPO';
    return IPOModel(
      companyId: json['companyid'] ?? '',
      name: name,
      details: json['details'] ?? '',
      priceRange: json['priceRange'] ?? 'No price',
      gmp: json['gmp'] ?? 'No GMP',
      subscription: json['subscription'] ?? 'No subscription',
      date: json['date'] ?? 'No date',
      type: json['type'] ?? 'Unknown',
      startDate: json['start_dt'] ?? '',
      isMainBoard: name.toLowerCase().contains('mainboard'),
    );
  }
}
