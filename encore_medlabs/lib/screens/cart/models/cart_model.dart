import 'package:encore_medlabs/screens/cart/models/test_model.dart';
import 'package:flutter/foundation.dart';

class CartModel extends ChangeNotifier {
  final List<Test> cartItems = [];
  int subTotal = 0;
  int discount = 0;
  int finalAmount = 0;

  int items = 0;

  void addToCart(Test test) {
    cartItems.add(test);
    calculatePrices();
    notifyListeners(); // Notify listeners about the change
  }

  void removeFromCart(Test test) {
    cartItems.remove(test);
    calculatePrices();
    notifyListeners(); // Notify listeners about the change
  }

  void clearCart() {
    cartItems.clear();
    calculatePrices();
    notifyListeners(); // Notify listeners about the change
  }

  List<String> getTestNames() {
    return cartItems.map((test) => test.name).toList();
  }

  void calculatePrices() {
    items = cartItems.length;
    subTotal = cartItems.fold(0, (total, test) => total + test.price) +
        (500 * cartItems.length);
    discount = 500 * cartItems.length;
    finalAmount = subTotal - discount;
    notifyListeners();
  }
}
