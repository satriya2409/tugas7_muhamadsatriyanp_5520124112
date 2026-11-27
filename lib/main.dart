
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// ================= MODEL MAKANAN =================

class Food {
  final String nama;
  final int harga;
  final String deskripsi;
  final String gambar;

  const Food({
    required this.nama,
    required this.harga,
    required this.deskripsi,
    required this.gambar,
  });
}

// ================= MODEL KERANJANG =================

class CartItem {
  final Food food;
  int jumlah;

  CartItem({
    required this.food,
    this.jumlah = 1,
  });
}

// ================= DATA MAKANAN =================

final List<Food> daftarMakanan = [
  Food(
    nama: 'Nasi Goreng',
    harga: 15000,
    deskripsi:
        'Nasi goreng spesial dengan bumbu pilihan, telur, '
        'dan tambahan sayuran yang lezat.',
    gambar:
        'https://images.unsplash.com/photo-1603133872878-684f208fb84b?w=600',
  ),
  Food(
    nama: 'Mie Ayam',
    harga: 12000,
    deskripsi:
        'Mie ayam dengan topping ayam kecap, sayuran, '
        'dan kuah kaldu yang gurih.',
    gambar:
        'https://images.unsplash.com/photo-1569718212165-3a8278d5f624?w=600',
  ),
  Food(
    nama: 'Sate Ayam',
    harga: 20000,
    deskripsi:
        'Sate ayam yang dibakar dengan bumbu khas '
        'dan disajikan bersama saus kacang.',
    gambar:
        'https://images.unsplash.com/photo-1529042410759-befb1204b468?w=600',
  ),
  Food(
    nama: 'Burger',
    harga: 25000,
    deskripsi:
        'Burger dengan daging sapi, keju, sayuran segar, '
        'dan saus spesial.',
    gambar:
        'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=600',
  ),
  Food(
    nama: 'Pizza',
    harga: 35000,
    deskripsi:
        'Pizza dengan topping keju, saus tomat, '
        'dan berbagai pilihan bahan.',
    gambar:
        'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=600',
  ),
  Food(
    nama: 'Ayam Geprek',
    harga: 18000,
    deskripsi:
        'Ayam goreng crispy dengan sambal geprek '
        'pedas dan nasi hangat.',
    gambar:
        'https://images.unsplash.com/photo-1626082927389-6cd097cdc6ec?w=600',
  ),
  Food(
    nama: 'Ramen',
    harga: 28000,
    deskripsi:
        'Ramen dengan kuah kaldu, mie kenyal, '
        'telur, dan topping pilihan.',
    gambar:
        'https://images.unsplash.com/photo-1569718212165-3a8278d5f624?w=600',
  ),
  Food(
    nama: 'Es Kopi',
    harga: 10000,
    deskripsi:
        'Minuman kopi dingin dengan perpaduan '
        'kopi dan susu yang menyegarkan.',
    gambar:
        'https://images.unsplash.com/photo-1461023058943-07fcbe16d735?w=600',
  ),
];

// ================= FORMAT RUPIAH =================

String formatRupiah(int harga) {
  String angka = harga.toString();
  String hasil = '';

  for (int i = 0; i < angka.length; i++) {
    hasil += angka[i];

    int sisa = angka.length - i - 1;

    if (sisa > 0 && sisa % 3 == 0) {
      hasil += '.';
    }
  }

  return 'Rp $hasil';
}

// ================= APLIKASI UTAMA =================

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Food Store',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.orange,
        ),
        useMaterial3: true,
      ),
      home: const FoodPage(),
    );
  }
}

// ================= HALAMAN DAFTAR MAKANAN =================

class FoodPage extends StatefulWidget {
  const FoodPage({super.key});

  @override
  State<FoodPage> createState() => _FoodPageState();
}

class _FoodPageState extends State<FoodPage> {
  bool isGrid = true;

  final List<CartItem> cartItems = [];

  void tambahKeKeranjang(Food food) {
    setState(() {
      int index = cartItems.indexWhere(
        (item) => item.food.nama == food.nama,
      );

      if (index != -1) {
        cartItems[index].jumlah++;
      } else {
        cartItems.add(
          CartItem(food: food),
        );
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${food.nama} ditambahkan ke keranjang'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void bukaDetail(Food food) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FoodDetailPage(
          food: food,
          onAddToCart: () {
            tambahKeKeranjang(food);
          },
        ),
      ),
    );
  }

  void bukaKeranjang() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CartPage(
          cartItems: cartItems,
        ),
      ),
    );

    setState(() {});
  }

  int get jumlahKeranjang {
    int jumlah = 0;

    for (var item in cartItems) {
      jumlah += item.jumlah;
    }

    return jumlah;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Food Store',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                isGrid = !isGrid;
              });
            },
            icon: Icon(
              isGrid ? Icons.list : Icons.grid_view,
            ),
            tooltip: 'Ubah tampilan',
          ),
          Stack(
            children: [
              IconButton(
                onPressed: bukaKeranjang,
                icon: const Icon(Icons.shopping_cart),
              ),
              if (jumlahKeranjang > 0)
                Positioned(
                  right: 5,
                  top: 5,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '$jumlahKeranjang',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),

      body: isGrid
          ? GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.68,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: daftarMakanan.length,
              itemBuilder: (context, index) {
                final food = daftarMakanan[index];

                return FoodCard(
                  food: food,
                  onTap: () => bukaDetail(food),
                );
              },
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: daftarMakanan.length,
              itemBuilder: (context, index) {
                final food = daftarMakanan[index];

                return FoodListTile(
                  food: food,
                  onTap: () => bukaDetail(food),
                );
              },
            ),
    );
  }
}

// ================= CARD MAKANAN GRID =================

class FoodCard extends StatelessWidget {
  final Food food;
  final VoidCallback onTap;

  const FoodCard({
    super.key,
    required this.food,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 3,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Image.network(
                food.gambar,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Center(
                    child: Icon(
                      Icons.fastfood,
                      size: 60,
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    food.nama,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    formatRupiah(food.harga),
                    style: const TextStyle(
                      color: Colors.orange,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'Klik untuk detail',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= ITEM MAKANAN LIST =================

class FoodListTile extends StatelessWidget {
  final Food food;
  final VoidCallback onTap;

  const FoodListTile({
    super.key,
    required this.food,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.all(10),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            food.gambar,
            width: 75,
            height: 75,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return const Icon(Icons.fastfood);
            },
          ),
        ),
        title: Text(
          food.nama,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 5),
            Text(formatRupiah(food.harga)),
            const SizedBox(height: 5),
            const Text(
              'Klik untuk melihat detail',
              style: TextStyle(fontSize: 12),
            ),
          ],
        ),
        trailing: const Icon(Icons.arrow_forward_ios),
      ),
    );
  }
}

// ================= HALAMAN DETAIL MAKANAN =================

class FoodDetailPage extends StatelessWidget {
  final Food food;
  final VoidCallback onAddToCart;

  const FoodDetailPage({
    super.key,
    required this.food,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Makanan'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              food.gambar,
              width: double.infinity,
              height: 280,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return const SizedBox(
                  height: 280,
                  child: Center(
                    child: Icon(
                      Icons.fastfood,
                      size: 80,
                    ),
                  ),
                );
              },
            ),

            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    food.nama,
                    style: const TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    formatRupiah(food.harga),
                    style: const TextStyle(
                      fontSize: 22,
                      color: Colors.orange,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    'Deskripsi Makanan',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    food.deskripsi,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 30),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: onAddToCart,
                      icon: const Icon(Icons.shopping_cart),
                      label: const Text('Tambah ke Keranjang'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.all(15),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= HALAMAN KERANJANG =================

class CartPage extends StatefulWidget {
  final List<CartItem> cartItems;

  const CartPage({
    super.key,
    required this.cartItems,
  });

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  late List<CartItem> cartItems;

  @override
  void initState() {
    super.initState();

    cartItems = widget.cartItems;
  }

  int get totalHarga {
    int total = 0;

    for (var item in cartItems) {
      total += item.food.harga * item.jumlah;
    }

    return total;
  }

  // FUNGSI HAPUS PRODUK
  void hapusProduk(int index) {
    setState(() {
      cartItems.removeAt(index);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Produk berhasil dihapus'),
      ),
    );
  }

  void tambahJumlah(int index) {
    setState(() {
      cartItems[index].jumlah++;
    });
  }

  void kurangJumlah(int index) {
    setState(() {
      if (cartItems[index].jumlah > 1) {
        cartItems[index].jumlah--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Keranjang Belanja'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),

      body: cartItems.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.shopping_cart_outlined,
                    size: 80,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 15),
                  Text(
                    'Keranjang masih kosong',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: cartItems.length,
                    itemBuilder: (context, index) {
                      final item = cartItems[index];

                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: Padding(
                          padding: const EdgeInsets.all(10),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius:
                                    BorderRadius.circular(8),
                                child: Image.network(
                                  item.food.gambar,
                                  width: 75,
                                  height: 75,
                                  fit: BoxFit.cover,
                                  errorBuilder: (
                                    context,
                                    error,
                                    stackTrace,
                                  ) {
                                    return const SizedBox(
                                      width: 75,
                                      height: 75,
                                      child: Icon(
                                        Icons.fastfood,
                                        size: 40,
                                      ),
                                    );
                                  },
                                ),
                              ),

                              const SizedBox(width: 12),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.food.nama,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),

                                    const SizedBox(height: 5),

                                    Text(
                                      formatRupiah(
                                        item.food.harga,
                                      ),
                                      style: const TextStyle(
                                        color: Colors.orange,
                                        fontWeight:
                                            FontWeight.bold,
                                      ),
                                    ),

                                    Row(
                                      children: [
                                        IconButton(
                                          onPressed: () {
                                            kurangJumlah(index);
                                          },
                                          icon: const Icon(
                                            Icons.remove_circle,
                                          ),
                                          color: Colors.orange,
                                        ),

                                        Text(
                                          '${item.jumlah}',
                                        ),

                                        IconButton(
                                          onPressed: () {
                                            tambahJumlah(index);
                                          },
                                          icon: const Icon(
                                            Icons.add_circle,
                                          ),
                                          color: Colors.orange,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),

                              // TOMBOL HAPUS
                              ElevatedButton(
                                onPressed: () {
                                  hapusProduk(index);
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.red,
                                  foregroundColor: Colors.white,
                                ),
                                child: const Text('Hapus'),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                // TOTAL HARGA DAN CHECKOUT
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.orange[50],
                    border: const Border(
                      top: BorderSide(
                        color: Colors.orange,
                      ),
                    ),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Total Harga:',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          Text(
                            formatRupiah(totalHarga),
                            style: const TextStyle(
                              fontSize: 18,
                              color: Colors.orange,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 15),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: cartItems.isEmpty
                              ? null
                              : () {
                                  ScaffoldMessenger.of(context)
                                      .showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'Checkout berhasil!',
                                      ),
                                    ),
                                  );
                                },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.all(15),
                          ),
                          child: const Text(
                            'Checkout',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
