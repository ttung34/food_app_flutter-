import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:food_app/model/cart_item.dart';
import 'package:food_app/model/food_model.dart';
import 'package:intl/intl.dart';

class Restaurant extends ChangeNotifier {
  //getter
  List<FoodModel> get menu => _menu;
  List<CartItem> get cart => _cart;
  String get deliveryAddress => _deliveryAddress;
  String get numberPhone => _numberPhone;
  String get recipientName => _recipientName;
  int get itemCount => _itemCount;

  final List<FoodModel> _menu = [
    // burger
    FoodModel(
      name: "Classic Cheeseburger",
      description:
          "A juicy beef patty with melted cheddar, lettuce, tomato, and a hint of",
      imagePath: "lib/images/burgers/chesse_burger.png",
      price: 8.99,
      availableAddons: [
        Addon(name: "Extra cheese", price: 0.99),
        Addon(name: "Bacon", price: 1.99),
        Addon(name: "Avocado", price: 2.99),
      ],
      category: FoodCategory.burgers,
    ),
    FoodModel(
      name: "BBQ Burger",
      description:
          "A juicy BBQ patty with melted cheddar, lettuce, tomato, and a hint of",
      imagePath: "lib/images/burgers/aloha_burgre.png",
      price: 10.99,
      availableAddons: [
        Addon(name: "Extra cheese", price: 0.99),
        Addon(name: "Bacon", price: 1.99),
        Addon(name: "Avocado", price: 2.99),
      ],
      category: FoodCategory.burgers,
    ),
    FoodModel(
      name: "Classic Cheeseburger",
      description:
          "A juicy bqq aloha patty with melted cheddar, lettuce, tomato, and a hint of",
      imagePath: "lib/images/burgers/bbq_burger.png",
      price: 12.99,
      availableAddons: [
        Addon(name: "Extra cheese", price: 0.99),
        Addon(name: "Bacon", price: 1.99),
        Addon(name: "Avocado", price: 2.99),
      ],
      category: FoodCategory.burgers,
    ),
    FoodModel(
      name: "Classic Cheeseburger",
      description:
          "A juicy chicken burger patty with melted cheddar, lettuce, tomato, and a hint of",
      imagePath: "lib/images/burgers/chicken_burger.png",
      price: 13.99,
      availableAddons: [
        Addon(name: "Extra cheese", price: 0.99),
        Addon(name: "Bacon", price: 1.99),
        Addon(name: "Avocado", price: 2.99),
      ],
      category: FoodCategory.burgers,
    ),
    FoodModel(
      name: "Classic Cheeseburger",
      description:
          "A juicy beef patty with melted cheddar, lettuce, tomato, and a hint of",
      imagePath: "lib/images/burgers/vege_burger.png",
      price: 13.99,
      availableAddons: [
        Addon(name: "Extra cheese", price: 0.99),
        Addon(name: "Bacon", price: 1.99),
        Addon(name: "Avocado", price: 2.99),
      ],
      category: FoodCategory.burgers,
    ),

    // salad
    FoodModel(
      name: "Caesar Salad",
      description:
          "Salad is a healthy and refreshing dish made with fresh vegetables.",
      imagePath: "lib/images/salads/asiansename_salad.png",
      price: 5.99,
      availableAddons: [
        Addon(name: "Starter Salad", price: 0.80),
        Addon(name: "Side Salad", price: 1.20),
        Addon(name: "Main Course Salad", price: 1.30),
      ],
      category: FoodCategory.salads,
    ),
    FoodModel(
      name: "Greek Salad",
      description: "It is light, nutritious, and perfect for any meal.",
      imagePath: "lib/images/salads/caesar_salad.png",
      price: 3.99,
      availableAddons: [
        Addon(name: "Starter Salad", price: 0.80),
        Addon(name: "Side Salad", price: 1.20),
        Addon(name: "Main Course Salad", price: 1.30),
      ],
      category: FoodCategory.salads,
    ),
    FoodModel(
      name: "Garden Salad",
      description: "Salad can be served with dressing for extra flavor.",
      imagePath: "lib/images/salads/greek_salads.png",
      price: 5.99,
      availableAddons: [
        Addon(name: "Starter Salad", price: 0.80),
        Addon(name: "Side Salad", price: 1.20),
        Addon(name: "Main Course Salad", price: 1.30),
      ],
      category: FoodCategory.salads,
    ),
    FoodModel(
      name: "Coleslaw",
      description: "It provides vitamins, fiber, and energy for the body.",
      imagePath: "lib/images/salads/quinoa_salad.png",
      price: 2.99,
      availableAddons: [
        Addon(name: "Starter Salad", price: 0.80),
        Addon(name: "Side Salad", price: 1.20),
        Addon(name: "Main Course Salad", price: 1.30),
      ],
      category: FoodCategory.salads,
    ),
    FoodModel(
      name: "Caprese Salad",
      description:
          "Salad is a simple yet delicious choice for a balanced diet.",
      imagePath: "lib/images/salads/southwest_salads.png",
      price: 5.99,
      availableAddons: [
        Addon(name: "Starter Salad", price: 0.80),
        Addon(name: "Side Salad", price: 1.20),
        Addon(name: "Main Course Salad", price: 1.30),
      ],
      category: FoodCategory.salads,
    ),

    //sides
    FoodModel(
      name: "Garlic Bread",
      description: "Side dishes are foods served along with the main course.",
      imagePath: "lib/images/sides/garlic_bread_sides.png",
      price: 5.99,
      availableAddons: [
        Addon(name: "Starter Side", price: 0.80),
        Addon(name: "Accompaniment Side", price: 1.20),
        Addon(name: "Main Side", price: 1.30),
      ],
      category: FoodCategory.sides,
    ),
    FoodModel(
      name: "French Fries",
      description: "They make the meal more complete and flavorful.",
      imagePath: "lib/images/sides/loaddedfries_sides.png",
      price: 4.99,
      availableAddons: [
        Addon(name: "Starter Side", price: 0.80),
        Addon(name: "Accompaniment Side", price: 1.20),
        Addon(name: "Main Side", price: 1.30),
      ],
      category: FoodCategory.sides,
    ),
    FoodModel(
      name: "SideMashed Potatoess",
      description: "Common sides include rice, fries, salad, and vegetables.",
      imagePath: "lib/images/sides/mac_sides.png",
      price: 4.99,
      availableAddons: [
        Addon(name: "Starter Side", price: 0.80),
        Addon(name: "Accompaniment Side", price: 1.20),
        Addon(name: "Main Side", price: 1.30),
      ],
      category: FoodCategory.sides,
    ),
    FoodModel(
      name: "Onion Rings",
      description: "Sides add balance in taste, nutrition, and texture.",
      imagePath: "lib/images/sides/onion_rings_sides.png",
      price: 5.99,
      availableAddons: [
        Addon(name: "Starter Side", price: 0.80),
        Addon(name: "Accompaniment Side", price: 1.20),
        Addon(name: "Main Side", price: 1.30),
      ],
      category: FoodCategory.sides,
    ),
    FoodModel(
      name: "Steamed Vegetables",
      description:
          "They turn a simple meal into a satisfying dining experience",
      imagePath: "lib/images/sides/sweet_potato_side.png",
      price: 5.99,
      availableAddons: [
        Addon(name: "Starter Side", price: 0.80),
        Addon(name: "Accompaniment Side", price: 1.20),
        Addon(name: "Main Side", price: 1.30),
      ],
      category: FoodCategory.sides,
    ),

    // drinks
    FoodModel(
      name: "Orange Juice",
      description: "Drinks are beverages that refresh and hydrate the body.",
      imagePath: "lib/images/drinks/chanh_water.png",
      price: 0.99,
      availableAddons: [
        Addon(name: "Non-alcoholic Drinks", price: 0.10),
        Addon(name: "Alcoholic Drinks", price: 0.30),
        Addon(name: "Specialty Drinks", price: 0.50),
      ],
      category: FoodCategory.drinks,
    ),
    FoodModel(
      name: "Lemonade",
      description: "Drinks are beverages that refresh and hydrate the body.",
      imagePath: "lib/images/drinks/chanh_water.png",
      price: 0.99,
      availableAddons: [
        Addon(name: "Non-alcoholic Drinks", price: 0.10),
        Addon(name: "Alcoholic Drinks", price: 0.30),
        Addon(name: "Specialty Drinks", price: 0.50),
      ],
      category: FoodCategory.drinks,
    ),
    FoodModel(
      name: "Iced Tea",
      description: "Drinks are beverages that refresh and hydrate the body.",
      imagePath: "lib/images/drinks/cooktail.png",
      price: 0.99,
      availableAddons: [
        Addon(name: "Non-alcoholic Drinks", price: 0.10),
        Addon(name: "Alcoholic Drinks", price: 0.30),
        Addon(name: "Specialty Drinks", price: 0.50),
      ],
      category: FoodCategory.drinks,
    ),
    FoodModel(
      name: "Coffee",
      description: "Drinks are beverages that refresh and hydrate the body.",
      imagePath: "lib/images/drinks/drinks_coca.png",
      price: 0.99,
      availableAddons: [
        Addon(name: "Non-alcoholic Drinks", price: 0.10),
        Addon(name: "Alcoholic Drinks", price: 0.30),
        Addon(name: "Specialty Drinks", price: 0.50),
      ],
      category: FoodCategory.drinks,
    ),
    FoodModel(
      name: "Mineral Water",
      description: "Drinks are beverages that refresh and hydrate the body.",
      imagePath: "lib/images/drinks/serven_up.png",
      price: 0.99,
      availableAddons: [
        Addon(name: "Non-alcoholic Drinks", price: 0.10),
        Addon(name: "Alcoholic Drinks", price: 0.30),
        Addon(name: "Specialty Drinks", price: 0.50),
      ],
      category: FoodCategory.drinks,
    ),

    // desserts
    FoodModel(
      name: "Chocolate Cake",
      description: "Desserts are sweet dishes served after a meal.",
      imagePath: "lib/images/desserts/cake_chanh.png",
      price: 3.99,
      availableAddons: [
        Addon(name: "Light Desserts", price: 1.10),
        Addon(name: "Medium Desserts", price: 1.30),
        Addon(name: "Rich Desserts", price: 1.50),
      ],
      category: FoodCategory.desserts,
    ),
    FoodModel(
      name: "Desserts",
      description: "Desserts are sweet dishes served after a meal.",
      imagePath: "lib/images/desserts/socaola_dessets.png",
      price: 3.99,
      availableAddons: [
        Addon(name: "Light Desserts", price: 1.10),
        Addon(name: "Medium Desserts", price: 1.30),
        Addon(name: "Rich Desserts", price: 1.50),
      ],
      category: FoodCategory.desserts,
    ),
    FoodModel(
      name: "Cheesecake",
      description: "Desserts are sweet dishes served after a meal.",
      imagePath: "lib/images/desserts/cake_desset.png",
      price: 3.99,
      availableAddons: [
        Addon(name: "Light Desserts", price: 1.10),
        Addon(name: "Medium Desserts", price: 1.30),
        Addon(name: "Rich Desserts", price: 1.50),
      ],
      category: FoodCategory.desserts,
    ),
    FoodModel(
      name: "Ice Cream",
      description: "Desserts are sweet dishes served after a meal.",
      imagePath: "lib/images/desserts/desset_kem.png",
      price: 3.99,
      availableAddons: [
        Addon(name: "Light Desserts", price: 1.10),
        Addon(name: "Medium Desserts", price: 1.30),
        Addon(name: "Rich Desserts", price: 1.50),
      ],
      category: FoodCategory.desserts,
    ),
    FoodModel(
      name: "Brownies",
      description: "Desserts are sweet dishes served after a meal.",
      imagePath: "lib/images/desserts/goldern_dessets.png",
      price: 3.99,
      availableAddons: [
        Addon(name: "Light Desserts", price: 1.10),
        Addon(name: "Medium Desserts", price: 1.30),
        Addon(name: "Rich Desserts", price: 1.50),
      ],
      category: FoodCategory.desserts,
    ),
  ];

  //operations
  // add to cart
  final List<CartItem> _cart = [];

  double totalPrice = 0;

  void addToCart(FoodModel foodModel, List<Addon> selectedAddons) {
    CartItem? cartItem = _cart.firstWhereOrNull((item) {
      //check if the food item are the same
      bool isSameFood = item.foodModel == foodModel;

      // check if the list of selected addons are the same
      bool isSameAddons = ListEquality().equals(
        item.selectedAddons,
        selectedAddons,
      );

      return isSameFood && isSameAddons;
    });

    // if item already exists, increase it's quantity
    if (cartItem != null) {
      cartItem.quantity++;
    }
    // otherwise, add a new cart item to the cart
    else {
      _cart.add(CartItem(foodModel: foodModel, selectedAddons: selectedAddons));
    }
    notifyListeners();
  }

  // remove from cart
  void removeFromCart(CartItem cartItem) {
    int cartIndex = _cart.indexOf(cartItem);

    if (cartItem != -1) {
      if (_cart[cartIndex].quantity > 1) {
        _cart[cartIndex].quantity--;
      } else {
        _cart.removeAt(cartIndex);
      }
    }
    notifyListeners();
  }

  //get total price of cart
  double getTotalPrice() {
    double total = 0.0;

    for (CartItem cartItem in _cart) {
      double itemTotal = cartItem.foodModel.price;

      for (Addon addon in cartItem.selectedAddons) {
        itemTotal += addon.price;
      }
      total += itemTotal * cartItem.quantity;
    }
    totalPrice = total;
    return totalPrice;
  }

  // get total number of item in cart
  int getTotalItemCount() {
    int totalItemCount = 0;
    for (CartItem cartItem in _cart) {
      totalItemCount += cartItem.quantity;
    }
    return totalItemCount;
  }

  // clear cart
  void clearCart() {
    _cart.clear();
    notifyListeners();
  }

  // generate a receipt
  String displayCartReceipt() {
    final receipt = StringBuffer();
    receipt.writeln("Here's your receipt");
    receipt.writeln();

    String formattedDate = DateFormat(
      "yyyy-MM-dd HH:mm:ss",
    ).format(DateTime.now());
    receipt.writeln(formattedDate);
    receipt.writeln();
    receipt.writeln();

    for (final cartItem in _cart) {
      receipt.writeln(
        "${cartItem.quantity} x ${cartItem.foodModel.name} - ${_formatPrice(cartItem.foodModel.price)}",
      );
      if (cartItem.selectedAddons.isNotEmpty) {
        receipt.writeln("  Add-ons: ${_formatAddons(cartItem.selectedAddons)}");
      }
      receipt.writeln();
    }
    receipt.writeln("---------");
    receipt.writeln();
    receipt.writeln("Total Item: ${getTotalItemCount()}");
    receipt.writeln("Total Price: ${_formatPrice(getTotalPrice())}");
    receipt.writeln("Delivering to: $deliveryAddress");
    return receipt.toString();
  }

  //format double value into money
  String _formatPrice(double price) {
    return "\$${price.toStringAsFixed(2)}";
  }

  // format list of addons into a string summary
  String _formatAddons(List<Addon> addons) {
    return addons
        .map((addon) => "${addon.name} (${_formatPrice(addon.price)})")
        .join(", ");
  }

  // delivery address
  String _deliveryAddress = "99 Hollywood blv";
  String _numberPhone = "0892 *** ***";
  String _recipientName = "Nguyen Van A";

  //update delivery
  void updateDeliveryAddress(
    String newAddress,
    String numberPhoneNew,
    String newRecipientName,
  ) {
    _deliveryAddress = newAddress;
    _numberPhone = numberPhoneNew;
    _recipientName = newRecipientName;
    notifyListeners();
  }

  int _itemCount = 0;

  void addCount() {
    _itemCount++;
    notifyListeners();
  }

  void removeCount() {
    _itemCount++;
    notifyListeners();
  }
}
