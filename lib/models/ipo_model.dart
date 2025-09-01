class IPOModel {
  final String name;
  final String company;
  final String time;
  final String price_range;
  final String gmp;
  final String subscription;

  IPOModel({
    required this.name,
    required this.company,
    required this.time,
    required this.price_range,
    required this.gmp,
    required this.subscription
  });

  factory IPOModel.fromJson(Map<String, dynamic> json) {
    return IPOModel(
      name: json['name'] ?? 'Unknown IPO',
      company: json['company'] ?? 'No company',
      time: json['time']?? 'No time',
      price_range: json['price_range']?? 'No price',
      gmp: json['gmp']?? 'No GMP',
      subscription: json['subscription']??'No subscription'
    );
  }
}
