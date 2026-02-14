import '../models/product.dart';

class ProductData {
  static List<Product> getProducts() {
  
    return [
      Product(
        id: 1,
        name: 'Akıllı Telefon Pro X',
        description:
            'Son teknoloji işlemci, 6.7 inç AMOLED ekran, 108MP kamera sistemi ve 5000mAh pil kapasitesi ile güçlü performans sunar. Ultra hızlı şarj desteği ve 5G bağlantı.',
        price: 15999.99,
        imageUrl: 'assets/images/phone.jpeg',
        category: 'Elektronik',
      ),
      Product(
        id: 2,
        name: 'Kablosuz Kulaklık Elite',
        description:
            'Aktif gürültü önleme özelliği, 30 saate kadar pil ömrü, ergonomik tasarım ve kristal berraklığında ses kalitesi. Su ve ter geçirmez IPX4 sertifikalı.',
        price: 899.99,
        imageUrl: 'assets/images/headphone.jpeg',
        category: 'Elektronik',
      ),
      Product(
        id: 3,
        name: 'Spor Ayakkabı Runner',
        description:
            'Hafif ve dayanıklı yapı, hava yastıklı taban, nefes alabilen kumaş ve üstün kavrama sağlayan taban tasarımı ile her türlü spor aktivitesi için ideal.',
        price: 599.99,
        imageUrl: 'assets/images/shoes.jpeg',
        category: 'Spor',
      ),
      Product(
        id: 4,
        name: 'Dizüstü Bilgisayar Ultra',
        description:
            '15.6 inç Full HD ekran, Intel i7 işlemci, 16GB RAM, 512GB SSD. Uzun pil ömrü ve hafif alüminyum kasa ile iş ve eğlence için mükemmel performans.',
        price: 12499.99,
        imageUrl: 'assets/images/laptop.jpeg',
        category: 'Elektronik',
      ),
      Product(
        id: 5,
        name: 'Klasik Denim Ceket',
        description:
            'Zamansız tasarım, %100 pamuk kumaş, rahat kesim. Her mevsim rahatlıkla kullanabileceğiniz, çeşitli kombinlere uygun klasik bir parça.',
        price: 399.99,
        imageUrl: 'assets/images/jacket.jpeg',
        category: 'Giyim',
      ),
      Product(
        id: 6,
        name: 'Roman: Suç ve Ceza',
        description:
            'Dostoyevski\'nin ölümsüz eseri. İnsan psikolojisinin derinliklerine inen, etik ve ahlak üzerine düşündüren klasik bir Rus edebiyatı başyapıtı.',
        price: 89.99,
        imageUrl: 'assets/images/book.jpeg',
        category: 'Kitap',
      ),
      Product(
        id: 7,
        name: 'Kahve Makinesi Premium',
        description:
            'Profesyonel espresso yapımı, ayarlanabilir öğütme sistemi, otomatik süt köpürtme ve 1.8L su deposu. Sabah kahvenizi evinizde kafe kalitesinde yapın.',
        price: 2499.99,
        imageUrl: 'assets/images/coffee.jpeg',
        category: 'Ev & Yaşam',
      ),
      Product(
        id: 8,
        name: 'Akıllı Saat Fitness Pro',
        description:
            'Nabız takibi, uyku analizi, 50+ spor modu, GPS ve su geçirmez tasarım. 7 gün pil ömrü ve akıllı bildirimler ile sağlık asistanınız.',
        price: 1299.99,
        imageUrl: 'assets/images/watch.jpeg',
        category: 'Elektronik',
      ),
      Product(
        id: 9,
        name: 'Yoga Matı Premium',
        description:
            'Kaymaz yüzey, 6mm kalınlık, çevre dostu malzeme ve taşıma çantalı. Yoga, pilates ve diğer zemin egzersizleri için ideal konfor.',
        price: 249.99,
        imageUrl: 'assets/images/yoga.jpeg',
        category: 'Spor',
      ),
      Product(
        id: 10,
        name: 'LED Masa Lambası',
        description:
            'Ayarlanabilir parlaklık ve renk sıcaklığı, USB şarj portu, esnek kol tasarımı. Göz sağlığını koruyuyan flicker-free teknoloji.',
        price: 179.99,
        imageUrl: 'assets/images/lamp.jpeg',
        category: 'Ev & Yaşam',
      ),
      Product(
        id: 11,
        name: 'Bluetooth Hoparlör',
        description:
            '360 derece ses, 20 saat pil ömrü, su geçirmez IPX7, güçlü bas performansı. Plaj, kamp ve parti için ideal taşınabilir ses sistemi.',
        price: 599.99,
        imageUrl: 'assets/images/speaker.jpeg',
        category: 'Elektronik',
      ),
      Product(
        id: 12,
        name: 'Yün Kazak Klasik',
        description:
            '%100 merino yünü, yumuşak doku, çok yönlü stil. Hem rahat hem şık, kış aylarının vazgeçilmez kıyafeti.',
        price: 449.99,
        imageUrl: 'assets/images/sweater.jpeg',
        category: 'Giyim',
      ),
    ];
  }

  static List<Product> getProductsByCategory(String category) {
    return getProducts()
        .where((product) =>
            product.category.toLowerCase() == category.toLowerCase())
        .toList();
  }

  static List<Product> getProductsByPriceRange(
      double minPrice, double maxPrice) {
    return getProducts()
        .where((product) => product.price >= minPrice && product.price <= maxPrice)
        .toList();
  }
}