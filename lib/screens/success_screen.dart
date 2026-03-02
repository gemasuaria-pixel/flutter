import 'package:flutter/material.dart';

class SuccessScreen extends StatelessWidget {
  final String namaCustomer;
  final String metodeBayar;

  const SuccessScreen({
    super.key,
    required this.namaCustomer,
    required this.metodeBayar,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Generate fake order ID
    final orderId =
        'FS${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}';

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // ── Success Animation ──────────────────────
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0.0, end: 1.0),
                duration: const Duration(milliseconds: 600),
                curve: Curves.elasticOut,
                builder: (_, value, child) =>
                    Transform.scale(scale: value, child: child),
                child: Container(
                  width: 130,
                  height: 130,
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.check_circle_rounded,
                    size: 80,
                    color: Colors.green.shade500,
                  ),
                ),
              ),
              const SizedBox(height: 28),

              // ── Title ─────────────────────────────────
              const Text(
                'Pembayaran Berhasil! 🎉',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              Text(
                'Terima kasih, $namaCustomer!\nPesananmu sedang kami proses.',
                style: TextStyle(
                  color: Colors.grey.shade600,
                  height: 1.6,
                  fontSize: 15,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 28),

              // ── Order Detail Card ──────────────────────
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Column(
                  children: [
                    _DetailRow(
                      icon: Icons.receipt_outlined,
                      label: 'No. Pesanan',
                      value: '#$orderId',
                      valueColor: theme.colorScheme.primary,
                    ),
                    const SizedBox(height: 12),
                    _DetailRow(
                      icon: Icons.payment_outlined,
                      label: 'Metode Bayar',
                      value: metodeBayar,
                    ),
                    const SizedBox(height: 12),
                    _DetailRow(
                      icon: Icons.local_shipping_outlined,
                      label: 'Estimasi Tiba',
                      value: '2 – 3 hari kerja',
                    ),
                    const SizedBox(height: 12),
                    _DetailRow(
                      icon: Icons.task_alt_outlined,
                      label: 'Status',
                      value: 'Pesanan Dikonfirmasi',
                      valueColor: Colors.green.shade600,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 36),

              // ── Back to Home Button ────────────────────
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () =>
                      Navigator.popUntil(context, (r) => r.isFirst),
                  icon: const Icon(Icons.home_rounded),
                  label: const Text('Kembali ke Beranda'),
                ),
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () =>
                    Navigator.popUntil(context, (r) => r.isFirst),
                child: Text(
                  'Lanjut Belanja',
                  style:
                      TextStyle(color: theme.colorScheme.primary),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color? valueColor;

  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.grey.shade500),
        const SizedBox(width: 10),
        Text(
          label,
          style:
              TextStyle(color: Colors.grey.shade600, fontSize: 13),
        ),
        const Spacer(),
        Text(
          value,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 13,
            color: valueColor ?? const Color(0xFF1A1A2E),
          ),
        ),
      ],
    );
  }
}
