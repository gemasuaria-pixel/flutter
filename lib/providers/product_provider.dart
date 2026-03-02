import 'package:flutter/foundation.dart';
import '../models/product.dart';

class ProductProvider extends ChangeNotifier {
  final List<Product> _products = const [
    Product(
      id: 'p1',
      name: 'Sepatu Sneakers Nike Air',
      description:
          'Sepatu sneakers casual berkualitas tinggi dengan teknologi Air yang memberikan kenyamanan maksimal saat dipakai seharian. Cocok untuk aktivitas sehari-hari maupun olahraga ringan. Tersedia dalam berbagai ukuran.',
      price: 850000,
      imageUrl: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=600',
      category: 'Sepatu',
    ),
    Product(
      id: 'p2',
      name: 'Tas Ransel Laptop Premium',
      description:
          'Tas ransel multifungsi dengan kompartemen khusus laptop 15 inch, bahan canvas waterproof berkualitas tinggi. Dilengkapi banyak kantong untuk memudahkan organisasi barang bawaan kamu.',
      price: 320000,
      imageUrl: 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=600',
      category: 'Tas',
    ),
    Product(
      id: 'p3',
      name: 'Jam Tangan Casio Digital',
      description:
          'Jam tangan digital sporty dengan fitur stopwatch, alarm, dan tahan air 50m. Desain modern dan elegan cocok untuk segala kesempatan. Baterai tahan lama hingga 2 tahun pemakaian normal.',
      price: 475000,
      imageUrl: 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=600',
      category: 'Aksesori',
    ),
    Product(
      id: 'p4',
      name: 'Hoodie Oversize Fleece',
      description:
          'Hoodie oversize bahan fleece premium yang hangat dan nyaman. Desain minimalis dengan potongan loose fit yang sedang tren. Tersedia dalam berbagai pilihan warna netral yang mudah dipadukan.',
      price: 210000,
      imageUrl: 'https://images.unsplash.com/photo-1556821840-3a63f15732ce?w=600',
      category: 'Pakaian',
    ),
    Product(
      id: 'p5',
      name: 'Headset Gaming RGB',
      description:
          'Headset gaming dengan suara surround 7.1 virtual, mikrofon noise-cancelling, dan lampu RGB yang keren. Sangat nyaman dipakai berjam-jam berkat bahan ear-cup yang empuk dan headband yang adjustable.',
      price: 390000,
      imageUrl: 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=600',
      category: 'Elektronik',
    ),
    Product(
      id: 'p6',
      name: 'Kemeja Flanel Kotak-Kotak',
      description:
          'Kemeja flanel motif kotak-kotak klasik berbahan katun tebal yang hangat. Cocok untuk gaya kasual sehari-hari maupun semi-formal. Jahitan rapi dan tahan lama.',
      price: 165000,
      imageUrl: 'https://images.unsplash.com/photo-1602810318383-e386cc2a3ccf?w=600',
      category: 'Pakaian',
    ),
    Product(
      id: 'p7',
      name: 'Topi Baseball Unisex',
      description:
          'Topi baseball bahan twill premium dengan bordir logo yang detail. Ukuran adjustable sehingga muat untuk semua kepala. Desain simpel namun stylish untuk melengkapi outfit harian kamu.',
      price: 89000,
      imageUrl: 'https://images.unsplash.com/photo-1588850561407-ed78c282e89b?w=600',
      category: 'Aksesori',
    ),
    Product(
      id: 'p8',
      name: 'Celana Jogger Cargo',
      description:
          'Celana jogger cargo dengan banyak kantong di sisi luar yang fungsional. Bahan spandex mix cotton yang stretch dan nyaman bergerak. Tali serut di pinggang dan pergelangan kaki untuk fit yang sempurna.',
      price: 195000,
      imageUrl: 'https://images.unsplash.com/photo-1624378439575-d8705ad7ae80?w=600',
      category: 'Pakaian',
    ),
  ];

  List<Product> get products => _products;

  List<Product> getByCategory(String category) {
    if (category == 'Semua') return _products;
    return _products.where((p) => p.category == category).toList();
  }

  List<String> get categories {
    final cats = _products.map((p) => p.category).toSet().toList();
    cats.sort();
    return ['Semua', ...cats];
  }
}
