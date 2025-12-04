import 'package:flutter/foundation.dart';
import 'package:madshop_ui_potapkin/models/product.dart';
import 'package:madshop_ui_potapkin/theme/app_assets.dart';
import 'package:madshop_ui_potapkin/models/selected_options.dart';

class AppStore extends ChangeNotifier {
  AppStore._() {
    _initProducts();
  }

  static final AppStore instance = AppStore._();

  final List<Product> products = [];
  final Set<String> favorites = {};
  final Set<String> cart = {};
  final Map<String, int> quantities = {}; // количество по id

  void _initProducts() {
    for (var i = 1; i <= 9; i++) {
      String imagePath = __getImageByIndex(i);
      products.add(Product(
        id: 'p$i',
        imagePath: imagePath,
        name: 'Женская вещичка невероятной красоты номер $i',
        price: '\$${(50 + i * 10).toString()}',
      ));
    }
  }

  static String __getImageByIndex(int i) {
    switch (i) {
      case 1:
        return AppAssets.img1;
      case 2:
        return AppAssets.img2;
      case 3:
        return AppAssets.img3;
      case 4:
        return AppAssets.img4;
      case 5:
        return AppAssets.img5;
      case 6:
        return AppAssets.img6;
      case 7:
        return AppAssets.img7;
      case 8:
        return AppAssets.img8;
      case 9:
        return AppAssets.img9;
      default:
        return AppAssets.img1;
    }
  }

  bool isFavorite(String id) => favorites.contains(id);
  bool isInCart(String id) => cart.contains(id);

  int getQuantity(String id) => quantities[id] ?? 1;

  void increaseQuantity(String id) {
    final current = getQuantity(id);
    quantities[id] = current + 1;
    notifyListeners();
  }

  void decreaseQuantity(String id) {
    final current = getQuantity(id);
    if (current > 1) {
      quantities[id] = current - 1;
      notifyListeners();
    } else {
      // если было 1 — удаляем из корзины
      removeFromCart(id);
    }
  }

  void toggleFavorite(String id) {
    if (favorites.contains(id)) {
      favorites.remove(id);
    } else {
      favorites.add(id);
    }
    notifyListeners();
  }

  void addToCart(String id) {
    cart.add(id);
    quantities.putIfAbsent(id, () => 1);
    notifyListeners();
  }

  void removeFromCart(String id) {
    cart.remove(id);
    quantities.remove(id);
    notifyListeners();
  }

  void toggleCart(String id) {
    if (cart.contains(id)) {
      cart.remove(id);
      quantities.remove(id);
    } else {
      cart.add(id);
      quantities.putIfAbsent(id, () => 1);
    }
    notifyListeners();
  }




  final Map<String, SelectedOptions> _selectedOptions = {};


  void setSelectedOptions(String productId, {required String color, required String size}) {
    _selectedOptions[productId] = SelectedOptions(color: color, size: size);
    notifyListeners();
  }

  SelectedOptions? getSelectedOptions(String productId) => _selectedOptions[productId];
}
