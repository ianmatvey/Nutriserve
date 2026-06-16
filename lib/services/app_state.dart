import 'dart:async';
import 'package:flutter/material.dart';
import '../models/patient_model.dart';
import '../models/menu_model.dart';
import '../models/order_model.dart';
import '../data/dummy_data.dart';

class AppState extends ChangeNotifier {
  Patient? _currentPatient;
  List<Order> _orders = [];
  bool _isLoading = false;
  Timer? _statusTimer;

  // ─── GETTERS ───────────────────────────────────────────────────────────────
  Patient? get currentPatient => _currentPatient;
  List<Order> get orders => List.unmodifiable(_orders);
  bool get isLoading => _isLoading;

  List<Order> get activeOrders => _orders
      .where((o) => o.status != OrderStatus.completed)
      .toList()
    ..sort((a, b) => b.orderDate.compareTo(a.orderDate));

  List<Order> get completedOrders => _orders
      .where((o) => o.status == OrderStatus.completed)
      .toList()
    ..sort((a, b) => b.orderDate.compareTo(a.orderDate));

  List<Order> get todayOrders {
    final today = DateTime.now();
    return _orders.where((o) {
      return o.orderDate.year == today.year &&
          o.orderDate.month == today.month &&
          o.orderDate.day == today.day;
    }).toList()
      ..sort((a, b) => b.orderDate.compareTo(a.orderDate));
  }

  // ─── LOGIN ─────────────────────────────────────────────────────────────────
  Future<bool> login(String patientId) async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 1200));

    try {
      final patient = DummyData.patients.firstWhere(
        (p) => p.id.toLowerCase() == patientId.toLowerCase(),
        orElse: () => throw Exception('Pasien tidak ditemukan'),
      );

      _currentPatient = patient;
      _orders = DummyData.getDummyOrders(patient.id);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  void logout() {
    _statusTimer?.cancel();
    _currentPatient = null;
    _orders = [];
    notifyListeners();
  }

  // ─── SMART MENU SELECTION ──────────────────────────────────────────────────
  List<MenuItem> getFilteredMenu(MealSchedule schedule) {
    if (_currentPatient == null) return [];

    return DummyData.menuItems.where((item) {
      // Check schedule
      if (!item.availableFor.contains(schedule)) return false;
      // Check safety
      return item.isSafeFor(
        _currentPatient!.allergies,
        _currentPatient!.dietTypes,
      );
    }).toList();
  }

  List<MenuItem> getAllMenuForSchedule(MealSchedule schedule) {
    return DummyData.menuItems
        .where((item) => item.availableFor.contains(schedule))
        .toList();
  }

  bool isMenuSafeForPatient(MenuItem item) {
    if (_currentPatient == null) return true;
    return item.isSafeFor(
      _currentPatient!.allergies,
      _currentPatient!.dietTypes,
    );
  }

  // ─── ORDERS ────────────────────────────────────────────────────────────────
  Future<Order> createOrder({
    required MenuItem menuItem,
    required MealSchedule schedule,
    required String notes,
  }) async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 800));

    final order = Order(
      id: 'ORD-${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}',
      patientId: _currentPatient!.id,
      menuItem: menuItem,
      mealSchedule: schedule,
      orderDate: DateTime.now(),
      notes: notes,
      status: OrderStatus.pendingValidation,
      statusHistory: [
        OrderStatusHistory(
          status: OrderStatus.pendingValidation,
          timestamp: DateTime.now(),
        ),
      ],
    );

    _orders.insert(0, order);
    _isLoading = false;
    notifyListeners();

    // Auto-progress order status
    _startStatusProgression(order);

    return order;
  }

  void _startStatusProgression(Order order) {
    final statusSteps = [
      const Duration(seconds: 8),   // pending → approved
      const Duration(seconds: 18),  // approved → processing
      const Duration(seconds: 30),  // processing → ready
      const Duration(seconds: 42),  // ready → delivered
      const Duration(seconds: 55),  // delivered → completed
    ];

    for (int i = 0; i < statusSteps.length; i++) {
      Future.delayed(statusSteps[i], () {
        final idx = _orders.indexWhere((o) => o.id == order.id);
        if (idx == -1) return;

        final nextStatus = OrderStatus.values[i + 1];
        final String? notes = _getAutoNotes(nextStatus);

        _orders[idx].status = nextStatus;
        _orders[idx].statusHistory.add(OrderStatusHistory(
          status: nextStatus,
          timestamp: DateTime.now(),
          notes: notes,
        ));
        notifyListeners();
      });
    }
  }

  String? _getAutoNotes(OrderStatus status) {
    switch (status) {
      case OrderStatus.approvedByNutritionist:
        return 'Menu telah divalidasi dan sesuai kebutuhan gizi pasien';
      case OrderStatus.processingKitchen:
        return 'Dapur mulai mempersiapkan pesanan';
      case OrderStatus.readyToDeliver:
        return 'Pesanan siap, sedang menunggu petugas pengiriman';
      case OrderStatus.delivered:
        return 'Pesanan sedang diantarkan ke kamar';
      case OrderStatus.completed:
        return 'Pesanan berhasil diterima';
      default:
        return null;
    }
  }

  Order? getOrderById(String id) {
    try {
      return _orders.firstWhere((o) => o.id == id);
    } catch (_) {
      return null;
    }
  }
}
