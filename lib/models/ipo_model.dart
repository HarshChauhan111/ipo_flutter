class IPOModel {
  final String companyId;
  final String name;
  final String details; // allotted / ongoing / upcoming
  final String priceRange;
  final String gmp;
  final String subscription;
  final String date;
  final String type; // upcoming / ongoing / allotted

  IPOModel({
    required this.companyId,
    required this.name,
    required this.details,
    required this.priceRange,
    required this.gmp,
    required this.subscription,
    required this.date,
    required this.type,
  });

  factory IPOModel.fromJson(Map<String, dynamic> json) {
    return IPOModel(
      companyId: json['companyid'] ?? '',
      name: json['name'] ?? 'Unknown IPO',
      details: json['details'] ?? '',
      priceRange: json['priceRange'] ?? 'No price',
      gmp: json['gmp'] ?? 'No GMP',
      subscription: json['subscription'] ?? 'No subscription',
      date: json['date'] ?? 'No date',
      type: json['type'] ?? 'Unknown',
    );
  }
}
