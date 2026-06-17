# NutriServe Mobile 🏥

Aplikasi mobile Flutter untuk e-catering rumah sakit — layanan nutrisi pasien rawat inap.

---

## 🚀 Cara Menjalankan

### Prasyarat
- Flutter SDK ≥ 3.0.0
- Dart SDK ≥ 3.0.0
- Android Studio / VS Code + Flutter extension
- Emulator Android / iOS atau perangkat fisik

### Langkah Setup

```bash
# 1. Masuk ke folder project
cd nutriserve_mobile

# 2. Install dependencies
flutter pub get

# 3. Jalankan aplikasi
flutter run
```

---

## 🔐 Akun Demo

Gunakan salah satu ID berikut untuk login:

| ID     | Nama         | Bangsal          | Diet                         | Alergi           |
|--------|--------------|------------------|------------------------------|------------------|
| P001   | Budi Santoso | Bangsal Melati   | Diet Diabetes, Rendah Gula   | Seafood, Kacang  |
| P002   | Sari Dewi    | Bangsal Anggrek  | Diet Ginjal, Rendah Protein  | Susu, Telur      |
| P003   | Ahmad Fauzi  | Bangsal Mawar    | Diet Lunak, Rendah Serat     | (tidak ada)      |

---

## 📱 Fitur Utama

### 1. Login Pasien
- Halaman welcome dengan animasi smooth
- Input ID pasien dengan validasi
- Daftar akun demo yang bisa di-tap

### 2. Dashboard (Beranda)
- Greeting dinamis (Pagi/Siang/Malam)
- Info kamar, bangsal, dan diet ringkas
- Ringkasan pesanan hari ini
- Pesanan aktif dengan progress bar
- Tips nutrisi berdasarkan jenis diet

### 3. Smart Menu Selection
- Filter otomatis berdasarkan diet pasien
- Alergen pasien disaring dari menu
- Tab jadwal: Sarapan / Makan Siang / Makan Malam / Snack
- Card menu lengkap: nama, deskripsi, kalori, protein, karbohidrat, lemak
- Label "Aman ✓" pada setiap menu yang lolos filter
- Auto-select jadwal berdasarkan jam saat ini

### 4. Buat Pesanan
- Review menu yang dipilih
- Pilih jadwal distribusi
- Tambah catatan opsional ke dapur
- Informasi alur pesanan

### 5. Sukses & Tracking
- Halaman sukses dengan animasi scale
- Auto-progress status pesanan (simulasi real-time)

### 6. Status & Timeline Pesanan
- Stepper visual 6 langkah:
  1. Pending Validasi
  2. Disetujui Ahli Gizi
  3. Diproses Dapur
  4. Siap Dikirim
  5. Dikirim
  6. Selesai
- Timestamp tiap tahap
- Catatan otomatis dari sistem

### 7. Riwayat Pesanan
- Tab Aktif & Selesai
- Progress bar untuk pesanan aktif
- Detail lengkap setiap pesanan

### 8. Profil Pasien
- Data personal lengkap
- Program diet dengan deskripsi
- Daftar alergi dengan ikon
- Kondisi medis
- Statistik pesanan
- Logout dengan konfirmasi

---

## 🗂️ Struktur Project

```
lib/
├── main.dart                        # Entry point
├── models/
│   ├── patient_model.dart           # Model Pasien, Diet, Alergen
│   ├── menu_model.dart              # Model Menu, MealSchedule
│   └── order_model.dart             # Model Pesanan, Status
├── data/
│   └── dummy_data.dart              # 3 pasien, 17 menu, riwayat pesanan
├── services/
│   └── app_state.dart               # State management (Provider)
├── theme/
│   └── app_theme.dart               # Warna, tipografi, shadow, radius
├── widgets/
│   └── common_widgets.dart          # Komponen reusable
└── screens/
    ├── auth/
    │   └── login_screen.dart
    ├── dashboard/
    │   ├── dashboard_screen.dart    # Bottom nav shell
    │   └── home_tab.dart
    ├── menu/
    │   └── menu_screen.dart         # Smart Menu Selection
    ├── order/
    │   ├── order_form_screen.dart   # Buat Pesanan
    │   ├── order_success_screen.dart
    │   ├── order_detail_screen.dart # Timeline status
    │   └── order_history_screen.dart
    └── profile/
        └── profile_screen.dart
```

---

## 🎨 Design System

| Token       | Nilai                |
|-------------|----------------------|
| Teal Dark   | `#0D3D3F`            |
| Teal Primary| `#0D7377`            |
| Green       | `#14A085`            |
| Blue Medical| `#1D5FA8`            |
| Background  | `#F5F3EF` (cream)    |
| Card        | `#FFFFFF`            |
| Border Radius | 12–24px            |
| Font Heading | Playfair Display    |
| Font Body   | Plus Jakarta Sans    |

---

## ⚙️ Simulasi Alur Sistem

Saat pesanan dibuat, status bergerak otomatis:

| Waktu    | Status                  |
|----------|-------------------------|
| 0s       | Pending Validasi        |
| +8s      | Disetujui Ahli Gizi     |
| +18s     | Diproses Dapur          |
| +30s     | Siap Dikirim            |
| +42s     | Dikirim                 |
| +55s     | Selesai                 |

---

## 📦 Dependencies

```yaml
provider: ^6.1.1           # State management
google_fonts: ^6.1.0       # Playfair Display + Plus Jakarta Sans
intl: ^0.19.0              # Format tanggal Bahasa Indonesia
```
