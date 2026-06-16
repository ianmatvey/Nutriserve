import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../services/app_state.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';
import '../../models/menu_model.dart';
import '../order/order_form_screen.dart';

class MenuScreen extends StatefulWidget {
  final bool standalone;
  const MenuScreen({super.key, this.standalone = false});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen>
    with SingleTickerProviderStateMixin {
  MealSchedule _selectedSchedule = MealSchedule.breakfast;
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: MealSchedule.values.length,
      vsync: this,
    );
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        setState(() {
          _selectedSchedule = MealSchedule.values[_tabController.index];
        });
      }
    });

    // Auto-select current meal time
    final hour = DateTime.now().hour;
    if (hour >= 9 && hour < 11) {
      _selectedSchedule = MealSchedule.snack;
      _tabController.animateTo(3);
    } else if (hour >= 11 && hour < 15) {
      _selectedSchedule = MealSchedule.lunch;
      _tabController.animateTo(1);
    } else if (hour >= 17 && hour < 20) {
      _selectedSchedule = MealSchedule.dinner;
      _tabController.animateTo(2);
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final patient = appState.currentPatient!;
    final filteredMenu = appState.getFilteredMenu(_selectedSchedule);

    return Scaffold(
      backgroundColor: AppColors.backgroundCream,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            backgroundColor: AppColors.backgroundCream,
            elevation: 0,
            leading: widget.standalone
                ? IconButton(
                    icon: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: AppColors.cardWhite,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: AppShadows.card,
                      ),
                      child: const Icon(
                        Icons.arrow_back_ios_new,
                        size: 16,
                        color: AppColors.textDark,
                      ),
                    ),
                    onPressed: () => Navigator.pop(context),
                  )
                : null,
            title: Text(
              'Smart Menu',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.textDark,
              ),
            ),
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(56),
              child: Container(
                color: AppColors.backgroundCream,
                child: TabBar(
                  controller: _tabController,
                  isScrollable: true,
                  tabAlignment: TabAlignment.start,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  labelPadding: const EdgeInsets.symmetric(horizontal: 4),
                  indicator: const BoxDecoration(),
                  dividerColor: Colors.transparent,
                  tabs: MealSchedule.values.map((s) => Tab(
                    child: MealScheduleChip(
                      schedule: s,
                      selected: s == _selectedSchedule,
                    ),
                  )).toList(),
                  onTap: (i) {
                    setState(() => _selectedSchedule = MealSchedule.values[i]);
                  },
                ),
              ),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // Smart filter info
                Container(
                  padding: const EdgeInsets.all(14),
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppColors.green.withOpacity(0.08),
                        AppColors.tealPrimary.withOpacity(0.05),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(AppRadius.md),
                    border: Border.all(
                      color: AppColors.green.withOpacity(0.2),
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: AppColors.green.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.auto_awesome,
                          color: AppColors.green,
                          size: 18,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Menu Dipersonalisasi untuk Anda',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: AppColors.tealDark,
                              ),
                            ),
                            Text(
                              'Menampilkan ${filteredMenu.length} menu aman • Diet: ${patient.dietTypes.first}${patient.allergies.isNotEmpty ? ' • Alergi disaring' : ''}',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 11,
                                color: AppColors.textMedium,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // Schedule time info
                _ScheduleTimeCard(schedule: _selectedSchedule),
                const SizedBox(height: 16),

                // Menu list
                if (filteredMenu.isEmpty)
                  EmptyState(
                    emoji: '🍽️',
                    title: 'Menu Tidak Tersedia',
                    subtitle: 'Tidak ada menu ${_selectedSchedule.label.toLowerCase()} yang sesuai dengan kondisi diet Anda saat ini.',
                  )
                else
                  ...filteredMenu.map((item) => _MenuCard(
                        item: item,
                        isSafe: true,
                        onSelect: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => OrderFormScreen(
                              menuItem: item,
                              initialSchedule: _selectedSchedule,
                            ),
                          ),
                        ),
                      )),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _ScheduleTimeCard extends StatelessWidget {
  final MealSchedule schedule;

  const _ScheduleTimeCard({required this.schedule});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: schedule.color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Row(
        children: [
          Icon(schedule.icon, color: schedule.color, size: 18),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                schedule.label,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textDark,
                ),
              ),
              Text(
                'Waktu distribusi: ${schedule.timeRange}',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 11,
                  color: AppColors.textLight,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MenuCard extends StatelessWidget {
  final MenuItem item;
  final bool isSafe;
  final VoidCallback onSelect;

  const _MenuCard({
    required this.item,
    required this.isSafe,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: AppColors.cardWhite,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        boxShadow: AppShadows.card,
        border: Border.all(
          color: isSafe
              ? AppColors.green.withOpacity(0.15)
              : AppColors.error.withOpacity(0.15),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Emoji box
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: AppColors.backgroundCream,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Center(
                    child: Text(
                      item.emoji,
                      style: const TextStyle(fontSize: 30),
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              item.name,
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textDark,
                              ),
                            ),
                          ),
                          if (isSafe)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.green.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.verified,
                                    color: AppColors.green,
                                    size: 12,
                                  ),
                                  const SizedBox(width: 3),
                                  Text(
                                    'Aman',
                                    style: GoogleFonts.plusJakartaSans(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.green,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.category,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 11,
                          color: AppColors.tealPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.description,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 12,
                          color: AppColors.textLight,
                          height: 1.5,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 14),

          // Nutrition row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Row(
              children: [
                NutrientChip(
                  label: 'Kalori',
                  value: '${item.calories.toInt()} kkal',
                  color: const Color(0xFFED8936),
                ),
                const SizedBox(width: 8),
                NutrientChip(
                  label: 'Protein',
                  value: '${item.protein}g',
                  color: AppColors.blueMedical,
                ),
                const SizedBox(width: 8),
                NutrientChip(
                  label: 'Karbo',
                  value: '${item.carbohydrate}g',
                  color: AppColors.green,
                ),
                const SizedBox(width: 8),
                NutrientChip(
                  label: 'Lemak',
                  value: '${item.fat}g',
                  color: const Color(0xFF805AD5),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // Diet tags
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Wrap(
              spacing: 6,
              runSpacing: 4,
              children: item.dietCategories.map((diet) => Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.tealPrimary.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  diet,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 10,
                    color: AppColors.tealPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              )).toList(),
            ),
          ),

          const SizedBox(height: 14),

          // Action
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 0, 18, 18),
            child: SizedBox(
              width: double.infinity,
              height: 44,
              child: ElevatedButton(
                onPressed: onSelect,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.tealPrimary,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.add_shopping_cart, size: 16),
                    const SizedBox(width: 8),
                    Text(
                      'Pilih Menu Ini',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
