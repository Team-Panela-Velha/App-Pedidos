class Tab {
  final int id;
  final double totalValue;
  final double subtotal;
  final double serviceFeeRate;
  final double serviceFeeAmount;
  final double discountBase;
  final double discountRate;
  final double discountAmount;
  final bool closed;
  final int tableId;
  final String tableCode;

  Tab({
    required this.id,
    required this.totalValue,
    this.subtotal = 0,
    this.serviceFeeRate = 0,
    this.serviceFeeAmount = 0,
    this.discountBase = 0,
    this.discountRate = 0,
    this.discountAmount = 0,
    required this.closed,
    required this.tableId,
    required this.tableCode,
  });

  factory Tab.fromJson(Map<String, dynamic> json) {
    return Tab(
      id: json['id'],
      totalValue: (json['totalValue'] as num?)?.toDouble() ?? 0.0,
      subtotal: (json['subtotal'] as num?)?.toDouble() ?? 0.0,
      serviceFeeRate: (json['serviceFeeRate'] as num?)?.toDouble() ?? 0.0,
      serviceFeeAmount: (json['serviceFeeAmount'] as num?)?.toDouble() ?? 0.0,
      discountBase: (json['discountBase'] as num?)?.toDouble() ?? 0.0,
      discountRate: (json['discountRate'] as num?)?.toDouble() ?? 0.0,
      discountAmount: (json['discountAmount'] as num?)?.toDouble() ?? 0.0,
      closed: json['closed'] ?? false,
      tableId: json['tableId'],
      tableCode: json['tableCode'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'totalValue': totalValue,
      'subtotal': subtotal,
      'serviceFeeRate': serviceFeeRate,
      'serviceFeeAmount': serviceFeeAmount,
      'discountBase': discountBase,
      'discountRate': discountRate,
      'discountAmount': discountAmount,
      'closed': closed,
      'tableId': tableId,
      'tableCode': tableCode,
    };
  }
}
