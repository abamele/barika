import 'package:flutter/material.dart';


enum OrderStatus {
  processing,
  shipped,
  delivered,
}

extension OrderStatusExtension on OrderStatus {
  String get label {
    switch (this) {
      case OrderStatus.processing:
        return 'Sipariş işleniyor';
      case OrderStatus.shipped:
        return 'Sipariş kargoya verildi';
      case OrderStatus.delivered:
        return 'Sipariş teslim edildi';
      default:
        return '';
    }
  }

  IconData get icon {
    switch (this) {
      case OrderStatus.processing:
        return Icons.pending;
      case OrderStatus.shipped:
        return Icons.local_shipping;
      case OrderStatus.delivered:
        return Icons.check_circle;
      default:
        return Icons.help_outline;
    }
  }
}
