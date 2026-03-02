import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/cart_provider.dart';
import '../screens/success_screen.dart';
import '../utils/currency.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final _namaCtrl = TextEditingController();
  final _alamatCtrl = TextEditingController();
  final _hpCtrl = TextEditingController();

  String _metodeBayar = 'Transfer Bank';
  bool _isProcessing = false;

  final _metode = [
    'Transfer Bank',
    'Kartu Kredit / Debit',
    'QRIS',
    'COD (Bayar di Tempat)',
  ];

  @override
  void dispose() {
    _namaCtrl.dispose();
    _alamatCtrl.dispose();
    _hpCtrl.dispose();
    super.dispose();
  }

  Future<void> _bayar() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isProcessing = true);

    // Simulasi proses pembayaran (1.5 detik)
    await Future.delayed(const Duration(milliseconds: 1500));

    if (!mounted) return;
    setState(() => _isProcessing = false);

    // Clear cart
    context.read<CartProvider>().clearCart();

    // Navigate to success screen (replace all previous routes)
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) => SuccessScreen(
          namaCustomer: _namaCtrl.text.trim(),
          metodeBayar: _metodeBayar,
        ),
      ),
      (route) => route.isFirst,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cart = context.watch<CartProvider>();
    final items = cart.items.values.toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // ── Data Pengiriman ──────────────────────────
              _Section(
                title: '📦 Data Pengiriman',
                child: Column(
                  children: [
                    TextFormField(
                      controller: _namaCtrl,
                      textCapitalization: TextCapitalization.words,
                      decoration: const InputDecoration(
                        labelText: 'Nama Lengkap',
                        prefixIcon: Icon(Icons.person_outline),
                      ),
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? 'Nama tidak boleh kosong'
                          : null,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _hpCtrl,
                      keyboardType: TextInputType.phone,
                      decoration: const InputDecoration(
                        labelText: 'Nomor HP',
                        prefixIcon: Icon(Icons.phone_outlined),
                        hintText: '08xxxxxxxxxx',
                      ),
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) {
                          return 'Nomor HP tidak boleh kosong';
                        }
                        if (v.trim().length < 10) {
                          return 'Nomor HP tidak valid';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _alamatCtrl,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        labelText: 'Alamat Lengkap',
                        prefixIcon: Icon(Icons.home_outlined),
                        hintText:
                            'Jalan, No. Rumah, RT/RW, Kelurahan, Kecamatan...',
                        alignLabelWithHint: true,
                      ),
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? 'Alamat tidak boleh kosong'
                          : null,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // ── Metode Pembayaran ────────────────────────
              _Section(
                title: '💳 Metode Pembayaran',
                child: Column(
                  children: _metode.map((m) {
                    return RadioListTile<String>(
                      title: Text(m,
                          style: const TextStyle(fontSize: 14)),
                      value: m,
                      groupValue: _metodeBayar,
                      contentPadding: EdgeInsets.zero,
                      dense: true,
                      activeColor: theme.colorScheme.primary,
                      onChanged: (v) =>
                          setState(() => _metodeBayar = v!),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 16),

              // ── Ringkasan Pesanan ────────────────────────
              _Section(
                title: '🧾 Ringkasan Pesanan',
                child: Column(
                  children: [
                    ...items.map(
                      (item) => Padding(
                        padding:
                            const EdgeInsets.symmetric(vertical: 4),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                '${item.product.name} ×${item.quantity}',
                                style:
                                    const TextStyle(fontSize: 13),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              formatRupiah(item.subtotal),
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 8),
                      child: Divider(),
                    ),
                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Ongkos Kirim',
                          style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 13),
                        ),
                        Text(
                          'GRATIS',
                          style: TextStyle(
                            color: Colors.green.shade600,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Total Pembayaran',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                        Text(
                          formatRupiah(cart.totalPrice),
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // ── Bayar Button ────────────────────────────
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isProcessing ? null : _bayar,
                  child: _isProcessing
                      ? const Row(
                          mainAxisAlignment:
                              MainAxisAlignment.center,
                          children: [
                            SizedBox(
                              height: 18,
                              width: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(width: 10),
                            Text('Memproses Pembayaran...'),
                          ],
                        )
                      : Text(
                          'Bayar ${formatRupiah(cart.totalPrice)}'),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Section Card Helper ────────────────────────────────────
class _Section extends StatelessWidget {
  final String title;
  final Widget child;

  const _Section({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }
}
