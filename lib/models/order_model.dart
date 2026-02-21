class OrderItem {
  final String name;
  final int quantity;
  final double price;

  OrderItem({
    required this.name,
    required this.quantity,
    required this.price,
  });
}

class OrderModel {
  final String id;
  final String status;
  final DateTime date;
  final double totalAmount;
  final List<OrderItem> items;

  OrderModel({
    required this.id,
    required this.status,
    required this.date,
    required this.totalAmount,
    required this.items,
  });
}