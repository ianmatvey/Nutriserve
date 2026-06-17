import 'package:flutter/material.dart';
import 'menu_model.dart';

enum OrderStatus {
  pendingValidation,
  approvedByNutritionist,
  processingKitchen,
  readyToDeliver,
  delivered,
  completed,
}

extension OrderStatusExtension on OrderStatus {
  String get label {
    switch (this) {
      case OrderStatus.pendingValidation:
        return 'Pending Validasi';
      case OrderStatus.approvedByNutritionist:
        return 'Disetujui Ahli Gizi';
      case OrderStatus.processingKitchen:
        return 'Diproses Dapur';
      case OrderStatus.readyToDeliver:
        return 'Siap Dikirim';
      case OrderStatus.delivered:
        return 'Dikirim';
      case OrderStatus.completed:
        return 'Selesai';
    }
  }

  String get description {
    switch (this) {
      case OrderStatus.pendingValidation:
        return 'Pesanan Anda sedang menunggu validasi dari sistem.';
      case OrderStatus.approvedByNutritionist:
        return 'Ahli gizi telah menyetujui menu pesanan Anda.';
      case OrderStatus.processingKitchen:
        return 'Dapur sedang mempersiapkan pesanan Anda.';
      case OrderStatus.readyToDeliver:
        return 'Pesanan siap dan sedang menunggu pengiriman.';
      case OrderStatus.delivered:
        return 'Pesanan sedang dalam perjalanan ke kamar Anda.';
      case OrderStatus.completed:
        return 'Pesanan telah diterima dan selesai.';
    }
  }

  Color get color {
    switch (this) {
      case OrderStatus.pendingValidation:
        return const Color(0xFFED8936);
      case OrderStatus.approvedByNutritionist:
        return const Color(0xFF14A085);
      case OrderStatus.processingKitchen:
        return const Color(0xFF1D5FA8);
      case OrderStatus.readyToDeliver:
        return const Color(0xFF805AD5);
      case OrderStatus.delivered:
        return const Color(0xFF2D9CDB);
      case OrderStatus.completed:
        return const Color(0xFF27AE60);
    }
  }

  IconData get icon {
    switch (this) {
      case OrderStatus.pendingValidation:
        return Icons.schedule_outlined;
      case OrderStatus.approvedByNutritionist:
        return Icons.verified_outlined;
      case OrderStatus.processingKitchen:
        return Icons.restaurant_outlined;
      case OrderStatus.readyToDeliver:
        return Icons.inventory_2_outlined;
      case OrderStatus.delivered:
        return Icons.delivery_dining_outlined;
      case OrderStatus.completed:
        return Icons.check_circle_outline;
    }
  }

  int get stepIndex => index;
}

class Order {
  final String id;
  final String patientId;
  final MenuItem menuItem;
  final MealSchedule mealSchedule;
  final DateTime orderDate;
  final String notes;
  OrderStatus status;
  final List<OrderStatusHistory> statusHistory;

  Order({
    required this.id,
    required this.patientId,
    required this.menuItem,
    required this.mealSchedule,
    required this.orderDate,
    required this.notes,
    required this.status,
    required this.statusHistory,
  });
}

class OrderStatusHistory {
  final OrderStatus status;
  final DateTime timestamp;
  final String? notes;

  const OrderStatusHistory({
    required this.status,
    required this.timestamp,
    this.notes,
  });
}
