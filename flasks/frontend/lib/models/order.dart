class Order {
  final String title;
  final String details;
  final double total;
  final String status;

  Order({required this.title, required this.details, required this.total, required this.status});

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      title: json['title'] as String,
      details: json['details'] as String,
      total: double.tryParse(json['total'].toString()) ?? 0.0,
      status: json['status'] as String,
    );
  }
}
