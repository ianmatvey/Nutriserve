import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../services/app_state.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';
import '../../models/patient_model.dart';
import '../../data/dummy_data.dart';
import '../auth/login_screen.dart';


class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final patient = appState.currentPatient!;
    final totalOrders = appState.orders.length;
    final completedOrders = appState.completedOrders.length;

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
                  padding: const EdgeInsets.fromLTRB(24, 20, 24, 36),
                  child: Column(
                    children: [
                      // Avatar
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.white.withOpacity(0.3),
                              Colors.white.withOpacity(0.1),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white.withOpacity(0.4),
                            width: 2,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            patient.avatarInitials,
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 28,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        patient.name,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'No. RM: ${patient.medicalRecord}',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 13,
                          color: Colors.white60,
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Stats row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _StatChip(
                              label: 'Total Pesanan', value: '$totalOrders'),
                          Container(
                            width: 1,
                            height: 28,
                            color: Colors.white30,
                            margin: const EdgeInsets.symmetric(horizontal: 16),
                          ),
                          _StatChip(
                              label: 'Selesai', value: '$completedOrders'),
                          Container(
                            width: 1,
                            height: 28,
                            color: Colors.white30,
                            margin: const EdgeInsets.symmetric(horizontal: 16),
                          ),
                          _StatChip(
                              label: 'Aktif',
                              value: '${appState.activeOrders.length}'),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 40),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const SizedBox(height: 4),

                // Patient info card
                _SectionCard(
                  title: 'Informasi Pasien',
                  icon: Icons.person_outline_rounded,
                  children: [
                    InfoRow(
                      icon: Icons.meeting_room_outlined,
                      label: 'Nomor Kamar',
                      value: 'Kamar ${patient.roomNumber}',
                    ),
                    const Divider(color: AppColors.divider, height: 16),
                    InfoRow(
                      icon: Icons.local_hospital_outlined,
                      label: 'Bangsal',
                      value: patient.ward,
                    ),
                    const Divider(color: AppColors.divider, height: 16),
                    InfoRow(
                      icon: Icons.medical_information_outlined,
                      label: 'Diagnosis',
                      value: patient.diagnosis,
                    ),
                    const Divider(color: AppColors.divider, height: 16),
                    InfoRow(
                      icon: Icons.calendar_today_outlined,
                      label: 'Tanggal Masuk',
                      value: patient.admissionDate,
                    ),
                    const Divider(color: AppColors.divider, height: 16),
                    InfoRow(
                      icon: Icons.medical_services_outlined,
                      label: 'Dokter',
                      value: patient.doctorName,
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Diet info card
                _SectionCard(
                  title: 'Program Diet',
                  icon: Icons.monitor_heart_outlined,
                  iconColor: AppColors.green,
                  children: [
                    ...patient.dietTypes.asMap().entries.map((e) {
                      final dietType = DummyData.dietTypes.firstWhere(
                        (d) => d.name == e.value,
                        orElse: () => DietType(
                          id: '',
                          name: e.value,
                          description: '',
                          color: AppColors.tealPrimary,
                          icon: Icons.local_dining_outlined,
                        ),
                      );
                      return Column(
                        children: [
                          if (e.key > 0)
                            const Divider(color: AppColors.divider, height: 16),
                          Row(
                            children: [
                              Container(
                                width: 36,
                                height: 36,
                                decoration: BoxDecoration(
                                  color: dietType.color.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Icon(
                                  dietType.icon,
                                  color: dietType.color,
                                  size: 18,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      e.value,
                                      style: GoogleFonts.plusJakartaSans(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.textDark,
                                      ),
                                    ),
                                    if (dietType.description.isNotEmpty)
                                      Text(
                                        dietType.description,
                                        style: GoogleFonts.plusJakartaSans(
                                          fontSize: 11,
                                          color: AppColors.textLight,
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  color: dietType.color.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  'Aktif',
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    color: dietType.color,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      );
                    }),
                  ],
                ),

                const SizedBox(height: 16),

                // Allergies card
                _SectionCard(
                  title: 'Alergi & Pantangan',
                  icon: Icons.warning_amber_outlined,
                  iconColor: const Color(0xFFED8936),
                  children: patient.allergies.isEmpty
                      ? [
                          Row(
                            children: [
                              const Icon(Icons.check_circle_outline,
                                  color: AppColors.green, size: 18),
                              const SizedBox(width: 10),
                              Text(
                                'Tidak ada alergi tercatat',
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 14,
                                  color: AppColors.textMedium,
                                ),
                              ),
                            ],
                          ),
                        ]
                      : patient.allergies.asMap().entries.map((e) {
                          final allergen = DummyData.allergens.firstWhere(
                            (a) => a.name == e.value,
                            orElse: () => Allergen(
                                id: '', name: e.value, icon: '⚠️'),
                          );
                          return Column(
                            children: [
                              if (e.key > 0)
                                const Divider(
                                    color: AppColors.divider, height: 16),
                              Row(
                                children: [
                                  Container(
                                    width: 36,
                                    height: 36,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFED8936)
                                          .withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Center(
                                      child: Text(
                                        allergen.icon,
                                        style: const TextStyle(fontSize: 18),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Text(
                                    e.value,
                                    style: GoogleFonts.plusJakartaSans(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.textDark,
                                    ),
                                  ),
                                  const Spacer(),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 3),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFED8936)
                                          .withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Text(
                                      'Alergi',
                                      style: GoogleFonts.plusJakartaSans(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w700,
                                        color: const Color(0xFFED8936),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          );
                        }).toList(),
                ),

                const SizedBox(height: 16),

                // Medical conditions
                _SectionCard(
                  title: 'Kondisi Medis',
                  icon: Icons.health_and_safety_outlined,
                  iconColor: AppColors.blueMedical,
                  children: patient.medicalConditions
                      .asMap()
                      .entries
                      .map((e) => Column(
                            children: [
                              if (e.key > 0)
                                const Divider(
                                    color: AppColors.divider, height: 16),
                              Row(
                                children: [
                                  Container(
                                    width: 8,
                                    height: 8,
                                    decoration: BoxDecoration(
                                      color: AppColors.blueMedical
                                          .withOpacity(0.6),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Text(
                                    e.value,
                                    style: GoogleFonts.plusJakartaSans(
                                      fontSize: 14,
                                      color: AppColors.textDark,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ))
                      .toList(),
                ),

                const SizedBox(height: 24),

                // Logout button
                OutlinedButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppRadius.xl),
                        ),
                        title: Text(
                          'Keluar',
                          style: GoogleFonts.plusJakartaSans(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        content: Text(
                          'Apakah Anda yakin ingin keluar dari akun ini?',
                          style: GoogleFonts.plusJakartaSans(fontSize: 14),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: Text(
                              'Batal',
                              style: GoogleFonts.plusJakartaSans(
                                color: AppColors.textLight,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              context.read<AppState>().logout();
                              Navigator.of(context).pushAndRemoveUntil(
                                MaterialPageRoute(
                                    builder: (_) => const LoginScreen()),
                                (route) => false,
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.error,
                            ),
                            child: Text(
                              'Keluar',
                              style: GoogleFonts.plusJakartaSans(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.error,
                    side: BorderSide(
                        color: AppColors.error.withOpacity(0.4), width: 1.5),
                    minimumSize: const Size.fromHeight(52),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppRadius.lg),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.logout_rounded, size: 18),
                      const SizedBox(width: 8),
                      Text(
                        'Keluar',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  final String label;
  final String value;

  const _StatChip({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: Colors.white,
          ),
        ),
        Text(
          label,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 11,
            color: Colors.white60,
          ),
        ),
      ],
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color? iconColor;
  final List<Widget> children;

  const _SectionCard({
    required this.title,
    required this.icon,
    this.iconColor,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardWhite,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        boxShadow: AppShadows.card,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 16, 18, 0),
            child: Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color:
                        (iconColor ?? AppColors.tealPrimary).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    icon,
                    size: 16,
                    color: iconColor ?? AppColors.tealPrimary,
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  title,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textDark,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const Divider(
              color: AppColors.divider, height: 1, indent: 18, endIndent: 18),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 12, 18, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: children,
            ),
          ),
        ],
      ),
    );
  }
}
