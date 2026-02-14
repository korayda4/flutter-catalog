import '../models/product_model.dart';
import '../services/api_service.dart';

class ProductRepository {
  final ApiService apiService;
  List<ProductModel>? _cachedProducts;
  DateTime? _cacheTime;
  static const _cacheDuration = Duration(minutes: 5);

  ProductRepository({ApiService? apiService})
      : apiService = apiService ?? ApiService();

  Future<List<ProductModel>> getAllProducts({bool forceRefresh = false}) async {
    if (!forceRefresh && _cachedProducts != null && _cacheTime != null) {
      if (DateTime.now().difference(_cacheTime!) < _cacheDuration) {
        return _cachedProducts!;
      }
    }

    if (_cachedProducts == null) {
      _cachedProducts = _getMockProducts();
      _cacheTime = DateTime.now();

      _fetchProductsInBackground();

      return _cachedProducts!;
    }

    try {
      final data = await apiService.get('/products.php');

      if (data is List) {
        _cachedProducts = data.map((json) => ProductModel.fromJson(json as Map<String, dynamic>)).toList();
        _cacheTime = DateTime.now();
        return _cachedProducts!;
      }

      throw Exception('Invalid data format');
    } catch (e) {
      try {
        final fallbackService = ApiService(baseUrl: 'https://fakestoreapi.com');
        final data = await fallbackService.get('/products');

        if (data is List) {
          _cachedProducts = data.map((json) => ProductModel.fromJson(json as Map<String, dynamic>)).toList();
          _cacheTime = DateTime.now();
          return _cachedProducts!;
        }
      } catch (fallbackError) {
        final mockData = _getMockProducts();
        _cachedProducts = mockData;
        _cacheTime = DateTime.now();
        return mockData;
      }

      final mockData = _getMockProducts();
      _cachedProducts = mockData;
      _cacheTime = DateTime.now();
      return mockData;
    }
  }

  void _fetchProductsInBackground() async {
    try {
      final data = await apiService.get('/products.php');

      if (data is List) {
        _cachedProducts = data.map((json) => ProductModel.fromJson(json as Map<String, dynamic>)).toList();
        _cacheTime = DateTime.now();
        return;
      }
    } catch (e) {
      try {
        final fallbackService = ApiService(baseUrl: 'https://fakestoreapi.com');
        final data = await fallbackService.get('/products');

        if (data is List) {
          _cachedProducts = data.map((json) => ProductModel.fromJson(json as Map<String, dynamic>)).toList();
          _cacheTime = DateTime.now();
        }
      } catch (_) {}
    }
  }

  Future<ProductModel?> getProductById(int id) async {
    try {
      final products = await getAllProducts();
      return products.firstWhere(
        (product) => product.id == id,
        orElse: () => throw Exception('Product not found'),
      );
    } catch (e) {
      return null;
    }
  }

  Future<List<ProductModel>> getProductsByCategory(String category) async {
    try {
      final products = await getAllProducts();
      return products.where((product) =>
        product.category.toLowerCase() == category.toLowerCase()
      ).toList();
    } catch (e) {
      return [];
    }
  }

  Future<List<ProductModel>> searchProducts(String query) async {
    try {
      final products = await getAllProducts();
      final lowercaseQuery = query.toLowerCase();

      return products.where((product) =>
        product.name.toLowerCase().contains(lowercaseQuery) ||
        product.description.toLowerCase().contains(lowercaseQuery) ||
        product.category.toLowerCase().contains(lowercaseQuery)
      ).toList();
    } catch (e) {
      return [];
    }
  }

  List<ProductModel> _getMockProducts() {
    return [
      ProductModel(
        id: 1,
        name: 'Klasik Beyaz Tişört',
        description: 'Saf pamuklu, rahat kesim beyaz tişört',
        price: 129.90,
        imageUrl: 'https://fakestoreapi.com/img/71-3HjGNDUL._AC_SY879._SX._UX._SY._UY_.jpg',
        category: 'Giyim',
        stock: 15,
        rating: 4.5,
      ),
      ProductModel(
        id: 2,
        name: 'Denim Kot Pantolon',
        description: 'Slim fit, koyu mavi denim pantolon',
        price: 299.90,
        imageUrl: 'https://fakestoreapi.com/img/71li-ujtlUL._AC_UX679_.jpg',
        category: 'Giyim',
        stock: 8,
        rating: 4.2,
      ),
      ProductModel(
        id: 3,
        name: 'Spor Ayakkabı',
        description: 'Hafif, nefes alabilen koşu ayakkabısı',
        price: 599.90,
        imageUrl: 'https://fakestoreapi.com/img/71pWzhdJNwL._AC_UL640_QL65_ML3_.jpg',
        category: 'Ayakkabı',
        stock: 12,
        rating: 4.7,
      ),
      ProductModel(
        id: 4,
        name: 'Deri Çanta',
        description: 'Hakiki deri, büyük kapasiteli omuz çantası',
        price: 449.90,
        imageUrl: 'https://fakestoreapi.com/img/81fPKd-2AYL._AC_SL1500_.jpg',
        category: 'Aksesuar',
        stock: 5,
        rating: 4.3,
      ),
      ProductModel(
        id: 5,
        name: 'Kadın Ceket',
        description: 'Modern tasarım, su geçirmez kadın ceketi',
        price: 799.90,
        imageUrl: 'https://fakestoreapi.com/img/51Y5NI-I5jL._AC_UX679_.jpg',
        category: 'Giyim',
        stock: 6,
        rating: 4.6,
      ),
      ProductModel(
        id: 6,
        name: 'Gümüş Kolye',
        description: '925 ayar gümüş, zarif tasarım kolye',
        price: 349.90,
        imageUrl: 'https://fakestoreapi.com/img/61sbMiUnoGL._AC_UL640_QL65_ML3_.jpg',
        category: 'Aksesuar',
        stock: 20,
        rating: 4.8,
      ),
      ProductModel(
        id: 7,
        name: 'Erkek Saat',
        description: 'Paslanmaz çelik, dijital ekranlı spor saat',
        price: 899.90,
        imageUrl: 'https://fakestoreapi.com/img/71YAIFU48IL._AC_UL640_QL65_ML3_.jpg',
        category: 'Aksesuar',
        stock: 10,
        rating: 4.4,
      ),
      ProductModel(
        id: 8,
        name: 'Laptop Çantası',
        description: '15.6 inç laptop için su geçirmez çanta',
        price: 279.90,
        imageUrl: 'https://fakestoreapi.com/img/81QpkIctqPL._AC_SX679_.jpg',
        category: 'Aksesuar',
        stock: 18,
        rating: 4.1,
      ),
    ];
  }

  void dispose() {
    apiService.dispose();
  }
}
