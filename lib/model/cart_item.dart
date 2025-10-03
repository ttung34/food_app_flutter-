import 'package:food_app/model/food_model.dart';

class CartItem {
  FoodModel foodModel;
  List<Addon> selectedAddons;
  int quantity;

  CartItem({
    required this.foodModel,
    required this.selectedAddons,
    this.quantity = 1,
  });

  double get totalPrice {
    double addonsPrice = selectedAddons.fold(
      0,
      (sum, addon) => sum + addon.price,
    );
    return (foodModel.price + addonsPrice) * quantity;
  }
}
