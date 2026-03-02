# 🛍️ Flutter Shop — Offline E-Commerce (Tugas Kampus)

Aplikasi e-commerce Flutter **100% offline** (tanpa Firebase / backend). Semua data menggunakan dummy local list dan state dikelola dengan **Provider**.

---

## ✨ Fitur

- 🏠 **Home** — Grid produk dengan filter kategori dan banner promo
- 📦 **Detail Produk** — Gambar besar, deskripsi, quantity selector
- 🛒 **Keranjang** — Kelola item, ubah qty, hitung total otomatis, badge counter
- 💳 **Checkout** — Form pengiriman, pilih metode bayar, ringkasan pesanan
- ✅ **Order Success** — Konfirmasi pesanan dengan nomor order acak

---

## 🏗️ Arsitektur

```
Provider (ChangeNotifier) + Separation of Concerns

lib/
├── models/          ← Data class murni (Product, CartItem)
├── providers/       ← Business logic & state (ProductProvider, CartProvider)
├── screens/         ← Halaman UI
├── widgets/         ← Komponen reusable (ProductCard)
├── utils/           ← Helper (format Rupiah)
└── main.dart        ← Entry point + MultiProvider + ThemeData
```

**Alur data:**
```
ProductProvider (dummy list)
       ↓
   HomeScreen  →  ProductDetailScreen
                         ↓
                  CartProvider (add/remove/qty)
                         ↓
                   CartScreen  →  CheckoutScreen  →  SuccessScreen
```

---

## 📦 Produk Sample (8 Item)

| Nama | Kategori | Harga |
|------|----------|-------|
| Sepatu Sneakers Nike Air | Sepatu | Rp 850.000 |
| Tas Ransel Laptop Premium | Tas | Rp 320.000 |
| Jam Tangan Casio Digital | Aksesori | Rp 475.000 |
| Hoodie Oversize Fleece | Pakaian | Rp 210.000 |
| Headset Gaming RGB | Elektronik | Rp 390.000 |
| Kemeja Flanel Kotak-Kotak | Pakaian | Rp 165.000 |
| Topi Baseball Unisex | Aksesori | Rp 89.000 |
| Celana Jogger Cargo | Pakaian | Rp 195.000 |

---

## 🚀 Cara Menjalankan

### 1. Pastikan Flutter sudah terinstall

```bash
flutter --version
# Pastikan versi ≥ 3.0.0
```

### 2. Install dependencies

```bash
flutter pub get
```

### 3. Jalankan aplikasi

```bash
# Android (pastikan emulator/device terhubung)
flutter run

# Web
flutter run -d chrome

# Windows Desktop
flutter run -d windows
```

### 4. Jika gambar produk tidak muncul

Pastikan device/emulator terhubung ke internet (gambar diambil dari Unsplash). Tidak diperlukan akun atau API key apapun.

---

## 📦 Dependencies

| Package | Fungsi |
|---------|--------|
| `provider` | State management |
| `cached_network_image` | Caching gambar dari internet |
| `intl` | Format mata uang Rupiah |

---

## 🔧 Kustomisasi

**Menambah produk baru** — Edit `lib/providers/product_provider.dart`, tambahkan item ke list `_products`.

**Ganti warna tema** — Edit `seedColor` di `main.dart`:
```dart
colorScheme: ColorScheme.fromSeed(
  seedColor: const Color(0xFF6C63FF), // ← Ganti warna ini
),
```

**Menambah field form checkout** — Edit `lib/screens/checkout_screen.dart`, tambahkan `TextFormField` baru.
