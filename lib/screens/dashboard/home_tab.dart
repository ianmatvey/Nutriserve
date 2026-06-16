import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../services/app_state.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';
import '../../models/order_model.dart';
import '../menu/menu_screen.dart';
import '../order/order_detail_screen.dart';
import '../order/order_history_screen.dart';
import '../../models/menu_model.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final patient = appState.currentPatient!;
    final todayOrders = appState.todayOrders;
    final activeOrders = appState.activeOrders;

    return Scaffold(
      backgroundColor: AppColors.backgroundCream,
      body: CustomScrollView(
        slivers: [
          // Header
          SliverToBoxAdapter(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.tealDark, AppColors.tealPrimary],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 25, 24, 32),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Top row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _getGreeting(),
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 13,
                                  color: Colors.white60,
                                ),
                              ),
                              Text(
                                patient.name,
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                          Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Center(
                              child: Text(
                                patient.avatarInitials,
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      // Info chips
                      Row(
                        children: [
                          _InfoChip(
                            icon: Icons.meeting_room_outlined,
                            label: 'Kamar ${patient.roomNumber}',
                          ),
                          const SizedBox(width: 8),
                          _InfoChip(
                            icon: Icons.local_hospital_outlined,
                            label: patient.ward,
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      // Diet info
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.white.withOpacity(0.2)),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.monitor_heart_outlined,
                              color: Colors.white70,
                              size: 16,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Diet: ${patient.dietTypes.join(', ')}',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 12,
                                color: Colors.white70,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            if (patient.allergies.isNotEmpty) ...[
                              const SizedBox(width: 8),
                              Container(
                                width: 1,
                                height: 12,
                                color: Colors.white30,
                              ),
                              const SizedBox(width: 8),
                              const Icon(
                                Icons.warning_amber_outlined,
                                color: Color(0xFFF6AD55),
                                size: 14,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '${patient.allergies.length} alergi',
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 12,
                                  color: const Color(0xFFF6AD55),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Main content
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 100),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // Quick action button
                Transform.translate(
                  offset: const Offset(0,0),
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.cardWhite,
                      borderRadius: BorderRadius.circular(AppRadius.xl),
                      boxShadow: AppShadows.card,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Pesan makanan sekarang',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textDark,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Menu disesuaikan dengan diet & kondisi Anda',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 12,
                            color: AppColors.textLight,
                          ),
                        ),
                        const SizedBox(height: 14),
                        GradientButton(
                          text: 'Lihat Menu & Pesan',
                          onPressed: () {
                            // Navigate to menu tab
                            final scaffold = context.findAncestorStateOfType<
                                State<StatefulWidget>>();
                            if (scaffold != null) {
                              (scaffold as dynamic).setState(() {});
                            }
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => const MenuScreen(standalone: true),
                              ),
                            );
                          },
                          icon: Icons.restaurant_menu_rounded,
                          height: 50,
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Today's orders summary
                SectionHeader(
  title: 'Pesanan Hari Ini',
  actionText: todayOrders.isNotEmpty ? 'Lihat Semua' : null,
  onAction: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const OrderHistoryScreen(),
      ),
    );
  },
),
                
                const SizedBox(height: 25),

                if (todayOrders.isEmpty)
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: AppColors.cardWhite,
                      borderRadius: BorderRadius.circular(AppRadius.lg),
                      boxShadow: AppShadows.card,
                    ),
                    child: Column(
                      children: [
                        const Text('🍽️', style: TextStyle(fontSize: 40)),
                        const SizedBox(height: 16),
                        Text(
                          'Belum ada pesanan hari ini',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textDark,
                          ),
                        ),
                        Text(
                          'Segera pesan makanan untuk pemenuhan nutrisi Anda',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 12,
                            color: AppColors.textLight,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  )
                else
                  ...todayOrders.map((order) => _OrderCard(
                        order: order,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => OrderDetailScreen(orderId: order.id),
                          ),
                        ),
                      )),

                const SizedBox(height: 24),

                // Active orders
                if (activeOrders.isNotEmpty) ...[
                  SectionHeader(
                    title: 'Pesanan Aktif',
                    actionText: 'Detail',
                    onAction: () {},
                  ),
                  const SizedBox(height: 12),
                  ...activeOrders.map((order) => _ActiveOrderCard(
                        order: order,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => OrderDetailScreen(orderId: order.id),
                          ),
                        ),
                      )),
                  const SizedBox(height: 24),
                ],

                // Nutrition tips
                _NutritionTipCard(
                  dietTypes: patient.dietTypes,
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Selamat Pagi,';
    if (hour < 17) return 'Selamat Siang,';
    return 'Selamat Malam,';
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _InfoChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: Colors.white70),
          const SizedBox(width: 5),
          Text(
            label,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 11,
              color: Colors.white70,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  final Order order;
  final VoidCallback onTap;

  const _OrderCard({required this.order, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.cardWhite,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          boxShadow: AppShadows.card,
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: order.mealSchedule.color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(
                  order.menuItem.emoji,
                  style: const TextStyle(fontSize: 22),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    order.menuItem.name,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    order.mealSchedule.label,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 12,
                      color: AppColors.textLight,
                    ),
                  ),
                ],
              ),
            ),
            StatusBadge(status: order.status, small: true),
          ],
        ),
      ),
    );
  }
}

class _ActiveOrderCard extends StatelessWidget {
  final Order order;
  final VoidCallback onTap;

  const _ActiveOrderCard({required this.order, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final progress = (order.status.stepIndex + 1) / OrderStatus.values.length;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              order.status.color.withOpacity(0.05),
              AppColors.cardWhite,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(
            color: order.status.color.withOpacity(0.2),
            width: 1.5,
          ),
          boxShadow: AppShadows.card,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(order.status.icon, color: order.status.color, size: 18),
                const SizedBox(width: 8),
                Text(
                  order.status.label,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: order.status.color,
                  ),
                ),
                const Spacer(),
                Text(
                  order.mealSchedule.label,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 11,
                    color: AppColors.textLight,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              order.menuItem.name,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: AppColors.textDark,
              ),
            ),
            const SizedBox(height: 12),
            // Progress bar
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: progress,
                backgroundColor: order.status.color.withOpacity(0.1),
                valueColor: AlwaysStoppedAnimation<Color>(order.status.color),
                minHeight: 6,
              ),
            ),
            const SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Langkah ${order.status.stepIndex + 1} dari ${OrderStatus.values.length}',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 11,
                    color: AppColors.textLight,
                  ),
                ),
                Text(
                  'Tap untuk detail →',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 11,
                    color: order.status.color,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _NutritionTipCard extends StatelessWidget {
  final List<String> dietTypes;

  const _NutritionTipCard({required this.dietTypes});

  @override
  Widget build(BuildContext context) {
    final tip = _getTip(dietTypes);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0D3D3F), Color(0xFF0D7377)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.tips_and_updates_outlined,
                      color: Color(0xFFF6AD55),
                      size: 16,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'Tips Nutrisi Anda',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: Colors.white60,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  tip,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 13,
                    color: Colors.white,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          const Text('💡', style: TextStyle(fontSize: 36)),
        ],
      ),
    );
  }

  String _getTip(List<String> diets) {
    if (diets.contains('Diet Diabetes')) {
      return 'Pilih makanan dengan indeks glikemik rendah. Batasi karbohidrat sederhana dan perbanyak serat.';
    }
    if (diets.contains('Diet Ginjal')) {
      return 'Batasi asupan kalium dan fosfor. Pilih menu dengan protein terkontrol sesuai anjuran dokter.';
    }
    if (diets.contains('Diet Lunak')) {
      return 'Konsumsi makanan bertekstur lunak untuk memudahkan proses pencernaan selama pemulihan.';
    }
    return 'Konsumsi makanan bergizi seimbang sesuai anjuran ahli gizi rumah sakit untuk pemulihan optimal.';
  }
}
