class PAN {
  final String number;
  final String id;

  PAN({required this.number, required this.id});

  Map<String, dynamic> toJson() => {
        'id': id,
        'number': number,
      };

  factory PAN.fromJson(Map<String, dynamic> json) {
    return PAN(
      id: json['id'],
      number: json['number'],
    );
  }
}