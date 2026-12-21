import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'cart_item.dart';
import 'food.dart';

class Resturant extends ChangeNotifier {

  // list of food items 
  final List<Food> _menu = [
    // burgers
    Food(
      name: 'Classic Cheeseburger', 
      description: 'A juicy beef patty topped with melted cheese, lettuce, tomato, and our special sauce, served on a toasted bun.', 
      imagePath: 'assets/images/burger/cheese_burder.jpg', 
      price: 8.99, 
      category: FoodCategory.burgers, 
      availableAddons: [
        Addon(name: 'Extra Cheese', price: 0.50),
        Addon(name: 'Bacon', price: 1.49),
        Addon(name: 'Avocado', price: 1.99),
    ]),
    Food(
      name: 'BBQ Bacon Burger', 
      description: 'Smoky BBQ sauce, crispy bacon, and onion rings on a beef patty, served with a side of fries.', 
      imagePath: 'assets/images/burger/bbq_burger.jpg', 
      price: 10.99, 
      category: FoodCategory.burgers, 
      availableAddons: [
        Addon(name: 'Grilled Onions', price: 0.99),
        Addon(name: 'Jalapeños', price: 1.49),
        Addon(name: 'Extra BBQ Sauce', price: 1.99),
    ]),
    Food(
      name: 'Veggie Burger', 
      description: 'A hearty veggie patty topped with freash avocado, lettuce, and tomato, served on a whole wheat bun with a side of sweet potato fries.', 
      imagePath: 'assets/images/burger/vege_burger.jpg', // ✅ إصلاح: المسار الفعلي
      price: 9.49, 
      category: FoodCategory.burgers, 
      availableAddons: [
        Addon(name: 'Vegan Cheese', price: 0.99),
        Addon(name: 'Grilled Mushrooms', price: 1.49),
        Addon(name: 'Hummus Spread', price: 1.99),
    ]),
    Food(
      name: 'Aloha Burger', 
      description: 'A char-grilled chicken breast topped with a slice of grilled pineapple, teriyaki sauce, and Swiss cheese, served on a brioche bun with a side of coleslaw.', 
      imagePath: 'assets/images/burger/aloha_burger.jpg', 
      price: 9.49, 
      category: FoodCategory.burgers, 
      availableAddons: [
        Addon(name: 'Teriyaki Glaze', price: 0.99),
        Addon(name: 'Extra Pineapple', price: 0.99),
        Addon(name: 'Bacon', price: 1.49),
    ]),
    Food(
      name: 'Blue Moon Burger', 
      description: 'This burger is a blue cheese lover\'s dream! A juicy beef patty topped with melted blue cheese, caramelized onions, and crispy bacon, served on a toasted bun with a side of sweet potato fries.',
      imagePath: 'assets/images/burger/blue_moon_burgur.jpg', // ✅ إصلاح: المسار الفعلي
      price: 9.49, 
      category: FoodCategory.burgers, 
      availableAddons: [
        Addon(name: 'Sautéed Onions', price: 0.99),
        Addon(name: 'Fried Eggs', price: 1.49),
        Addon(name: 'Spicy Mayo', price: 1.99),
    ]),

    // salads
    Food(
      name: 'Carser Salad', 
      description: 'Crisp romaine lattuce, parmesan cheese, croutons, and Caesar dressing.',
      imagePath: 'assets/images/salad/caesar_salad.jpg', 
      price: 7.99, 
      category: FoodCategory.salads, 
      availableAddons: [
        Addon(name: 'Grilled Chicken', price: 0.99),
        Addon(name: 'Anchovies', price: 1.49),
        Addon(name: 'Extra Parmesan', price: 1.99),
    ]),
    Food(
      name: 'Greek Salad', 
      description: 'Tomatoes, cucumbers, red onion, olives, feta cheese with olive oil and herbs.',
      imagePath: 'assets/images/salad/greek_salad.jpg', 
      price: 8.49, 
      category: FoodCategory.salads, 
      availableAddons: [
        Addon(name: 'Feta Cheese', price: 0.99),
        Addon(name: 'Kalamata Olives', price: 1.49),
        Addon(name: 'Grilled Shrimp', price: 1.99),
    ]),
    Food(
      name: 'Quinoa Salad', 
      description: 'Quinoa mixed with cucumbers, tomatoes, bell peppers, and a lemon vinaigrette.',
      imagePath: 'assets/images/salad/quinoa_salad.jpg', 
      price: 9.99, 
      category: FoodCategory.salads, 
      availableAddons: [
        Addon(name: 'Avocado', price: 0.99),
        Addon(name: 'Feta Cheese', price: 1.49),
        Addon(name: 'Grilled Chicken', price: 1.99),
    ]),
    Food(
      name: 'Asian Sesame Salad', 
      description: 'Delight in the flavors of the East with this sesame-infused salad. It includes mixed greens, shredded carrots, red cabbage, crunchy wonton strips, mandarin oranges, sliced almonds, and grilled teriyaki chicken, all tossed in a savory sesame ginger dressing.',
      imagePath: 'assets/images/salad/asian_salad.jpg', 
      price: 9.99, 
      category: FoodCategory.salads, 
      availableAddons: [
        Addon(name: 'Mandar Oranges', price: 0.99),
        Addon(name: 'Almond Slivers', price: 1.49),
        Addon(name: 'Extra Teriyaki Chicken', price: 1.99),
      ]
    ),
    Food(
      name: 'South West Chicken Salad', 
      description: 'This colorful salad combines the zesty flavors of the Southwest with grilled chicken, crisp romaine lettuce, black beans, sweet corn, cherry tomatoes, shredded cheddar cheese, and crunchy tortilla strips, all topped with a creamy chipotle ranch dressing.',
      imagePath: 'assets/images/salad/southwest_salad.jpg', 
      price: 9.99, 
      category: FoodCategory.salads, 
      availableAddons: [
        Addon(name: 'Sour Cream', price: 0.99),
        Addon(name: 'Pico de Gallo', price: 1.49),
        Addon(name: 'Guacamole', price: 1.99),
      ]
    ),

    // sides
    Food(
      name: 'Sweet Potato Fries', 
      description: 'Crispy sweet potato fries with a touch of sea salt, cooked until golden brown and served with your favorite dipping sauces.', 
      imagePath: 'assets/images/side/sweet_potato_side.jpg', 
      price: 4.99, 
      category: FoodCategory.sides, 
      availableAddons: [
        Addon(name: 'Cheese Sauce', price: 0.99),
        Addon(name: 'Truffle Oil', price: 1.49),
        Addon(name: 'Cajun', price: 1.99),
      ]
    ),
    Food(
      name: 'Onion Rings', 
      description: 'Golden and crispy onion rings,perfectly battered and fried until crunchy. A classic side dish served hot with your favorite dipping sauces.', 
      imagePath: 'assets/images/side/onion_rings_side.jpg', 
      price: 3.99, 
      category: FoodCategory.sides, 
      availableAddons: [
        Addon(name: 'Ranch Dip', price: 0.99),
        Addon(name: 'Spicy Mayo', price: 1.49),
        Addon(name: 'Parmesan Dust', price: 1.99),
      ]
    ),
    Food(
      name: 'Garlic Bread', 
      description: 'Warm and toasty garlic bread, topped with melted butter, fresh garlic, and herbs. Crispy on the outside, soft on the inside, and served with your favorite dipping sauce. ', 
      imagePath: 'assets/images/side/darlic_beard_side.jpg', // ✅ إصلاح: المسار الفعلي
      price: 4.99, 
      category: FoodCategory.sides, 
      availableAddons: [
        Addon(name: 'Extra Garlic', price: 0.99),
        Addon(name: 'Mozzarella Cheese', price: 1.49),
        Addon(name: 'Marinara Dip', price: 1.99),
      ]
    ),
    Food(
      name: 'Loaded Sweet Potato Fries', 
      description: 'Crispy sweet potato fries topped with melted cheddar cheese, bacon bits, green onions, and creamy sour cream for the ultimate loaded fries experience.', 
      imagePath: 'assets/images/side/loaded_frise_side.jpg', // ✅ إصلاح: المسار الفعلي
      price: 4.99, 
      category: FoodCategory.sides, 
      availableAddons: [
        Addon(name: 'Sour Cream', price: 0.99),
        Addon(name: 'Bacon Bits', price: 1.49),
        Addon(name: 'Green Onions', price: 1.99),
      ]
    ),
    Food(
      name: 'Crispy Mac & Cheese Bites', 
      description: 'Golden brown, bite-sized mac and cheese bites with a crispy coating and a rich, creamy cheese filling. Enjoy them with bacon bits, jalapeño slices, or a spicy sriracha drizzle for an extra kick.', 
      imagePath: 'assets/images/side/mac_side.jpg', // ✅ إصلاح: المسار الفعلي
      price: 4.99, 
      category: FoodCategory.sides, 
      availableAddons: [
        Addon(name: 'Bacon Bits', price: 0.99),
        Addon(name: 'Jalapeno Slices', price: 1.49),
        Addon(name: 'Sriracha Drizzle', price: 1.99),
      ]
    ),
    
    // desserts
    Food(
      name: 'Chocolate Brownie', 
      description: 'Rich and fudgy chocolate brownie with chunks of dark chocolate, baked until perfectly soft and gooey. A decadent dessert for every chocolate lover.', 
      imagePath: 'assets/images/desert/chocolate_brownie.jpg', 
      price: 5.99, 
      category: FoodCategory.desserts, 
      availableAddons: [
        Addon(name: 'Vanilla Ice Cream', price: 0.99),
        Addon(name: 'Hot Fudge', price: 1.49),
        Addon(name: 'Whipped Cream ', price: 1.99),
      ]
    ),
    Food(
      name: 'Cheese Cake', 
      description: 'Rich and creamy cheesecake with a buttery graham cracker crust and a smooth, velvety texture. A classic dessert perfect with your favorite toppings.', 
      imagePath: 'assets/images/desert/cheesecake.jpg', 
      price: 6.99, 
      category: FoodCategory.desserts, 
      availableAddons: [
        Addon(name: 'Strawberry Topping', price: 0.99),
        Addon(name: 'Blueberry Cmpote', price: 1.49),
        Addon(name: 'Chocolate Chips', price: 1.99),
      ]
    ),
    Food(
      name: 'Apple Pie', 
      description: 'Classic apple pie with a flaky crust and a sweet cinnamon apple filling, baked to golden perfection. A timeless dessert loved by everyone.', 
      imagePath: 'assets/images/desert/apple_pie.jpg', // ✅ إصلاح: المسار الفعلي (الحالة)
      price: 5.49, 
      category: FoodCategory.desserts, 
      availableAddons: [
        Addon(name: 'Caramel Sauce', price: 0.99),
        Addon(name: 'Vanilla Ice Cream', price: 1.49),
        Addon(name: 'Cinnamon Spice', price: 1.99),
      ]
    ),
    Food(
      name: 'Red Velvet Lava Cake', 
      description: 'A rich red velvet lava cake with a warm molten center and a soft, velvety texture. A decadent dessert finished with your favorite sweet toppings.', 
      imagePath: 'assets/images/desert/red_lava_cake.jpg', 
      price: 5.49, 
      category: FoodCategory.desserts, 
      availableAddons: [
        Addon(name: 'Raspberry Sauce', price: 0.99),
        Addon(name: 'Cream Cheese Icing', price: 1.49),
        Addon(name: 'Chocolate Sprinkles', price: 1.99),
      ]
    ),
    Food(
      name: 'Tiramisu',
      description: 'A classic Italian tiramisu made with delicate layers of espresso-soaked ladyfingers, creamy mascarpone filling, and a dusting of rich cocoa powder. A smooth, indulgent dessert finished with your favorite sweet toppings.',
      imagePath: 'assets/images/desert/tiramisu.jpg',
      price: 5.49,
      category: FoodCategory.desserts,
      availableAddons: [
        Addon(name: 'Chocolate Shavings', price: 0.99),
        Addon(name: 'Extra Cocoa Powder', price: 1.49),
        Addon(name: 'Whipped Cream', price: 1.99),
      ],
    ),

    // drinks
    Food(
      name: 'lemonade',
      description: 'Refreshing lemonade made with real lemons and a',
      imagePath: 'assets/images/drinks/lemonada.jpg',
      price: 2.99,
      category: FoodCategory.drinks,
      availableAddons: [
        Addon(name: 'Strawberry Flavor', price: 0.99),
        Addon(name: 'Mint Leaves', price: 1.49),
        Addon(name: 'Ginger Zest', price: 1.99),
      ],
    ),
    Food(
      name: 'Iced Tea',
      description: 'Chilled iced tea with a hint of lemon,',
      imagePath: 'assets/images/drinks/iced_tea.jpg', // ✅ إصلاح: ice_tea → iced_tea
      price: 2.99,
      category: FoodCategory.drinks,
      availableAddons: [
        Addon(name: 'Peach Flavor', price: 0.99),
        Addon(name: 'Lemon Slices', price: 1.49),
        Addon(name: 'Honey', price: 1.99),
      ],
    ),
    Food(
      name: 'Smoothie',
      description: 'A blend of fresh fruits and yogurt',
      imagePath: 'assets/images/drinks/smoothie.jpg',
      price: 4.99,
      category: FoodCategory.drinks,
      availableAddons: [
        Addon(name: 'Protein Powder', price: 0.99),
        Addon(name: 'Almond Milk', price: 1.49),
        Addon(name: 'Chia Seeds', price: 1.99),
      ],
    ),
    Food(
      name: 'Mojito',
      description: 'A classic Cuban cocktail with muddled ',
      imagePath: 'assets/images/drinks/mojito.jpg',
      price: 4.99,
      category: FoodCategory.drinks,
      availableAddons: [
        Addon(name: 'Extra Mint', price: 0.49),
        Addon(name: 'Raspberry Puree', price: 0.99),
        Addon(name: 'Splash of Coconut Rum', price: 1.99),
      ],
    ),
    Food(
      name: 'Caramel Macchiato',
      description: 'A layered coffee drink with steamed milk,',
      imagePath: 'assets/images/drinks/caramel_macchiato.jpg',
      price: 4.99,
      category: FoodCategory.drinks,
      availableAddons: [
        Addon(name: 'Extra Shot of Espresso', price: 0.99),
        Addon(name: 'Hazelunt Syrup', price: 0.49),
        Addon(name: 'Whipped Cream', price: 0.99),
      ],
    ),
  ];

  /*

  G E T T E R S

  */

  List<Food> get menu => _menu;
  List<CartItem> get cart => _cart;

  /*

  O P E R A T I O N S 
  
  */

  // user to cart
  final List<CartItem> _cart = [];

  // add to cart
  void addToCart(Food food, List<Addon> selectedAddons) {
    // see if there is a cart item with the same food and selected addons
    CartItem? cartItem = _cart.firstWhereOrNull((item) {
      // check if the food items are the same
      bool isSameFood = item.food == food;

      // check if the list of selected addons are the same
      bool isSameAddons = 
          ListEquality().equals(item.selectedAddons, selectedAddons);

      return isSameFood && isSameAddons;
    });

    // if item already exists in cart, increase quantity
    if (cartItem != null) {
      cartItem.quantity++;
    } 
    // otherwise, add a new cart item to the cart
    else {
      _cart.add(CartItem(food: food, selectedAddons: selectedAddons));
    }
    notifyListeners();
  }

  // remove from cart
  void removeFromCart(CartItem cartItem) {
    int cartIndex = _cart.indexOf(cartItem);
    if (cartIndex != -1) {
      // if quantity is greater than 1, decrease quantity
      if (_cart[cartIndex].quantity > 1) {
        _cart[cartIndex].quantity--;
      } 
      // otherwise, remove the item from the cart
      else {
        _cart.removeAt(cartIndex);
      }
    }
    notifyListeners();
  }

  // get total price of cart
  double getTotalPrice() {
    double total = 0.0;

    for (CartItem item in _cart) {
      double itemTotal = item.food.price;
      for (Addon addon in item.selectedAddons) {
        itemTotal += addon.price;
      }
      total += itemTotal * item.quantity;

    }
    return total;
  }

  // get total number of items in cart
  int getTotalItems() {
    int totalItemCount = 0;
    for (CartItem item in _cart) {
      totalItemCount += item.quantity;
    }
    return totalItemCount;
  }

  // ✅ إصلاح: حفظ آخر إيصال قبل تفريغ السلة
  String _lastReceipt = '';

  // clear cart 
  void clearCart() {
    // ✅ إصلاح: حفظ الإيصال قبل التفريغ عشان صفحة التوصيل تقدر تقرأه
    _lastReceipt = displayCartReceipt();
    _cart.clear();
    notifyListeners();
  }

  // ✅ إصلاح: جلب آخر إيصال محفوظ
  String get lastReceipt => _lastReceipt;


  /*

  H E L P E R S
  
  */

  // generate a receipt
  String displayCartReceipt(){
    final receipt = StringBuffer();
    receipt.writeln("Here's your receipt.");
    receipt.writeln();

    // format the data to include up to seconds only
    String formattedData = 
        DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now());

    receipt.writeln(formattedData);
    receipt.writeln();
    receipt.writeln('-----------');

    for(final cartItem in _cart){
      receipt.writeln(
        "${cartItem.quantity} * ${cartItem.food.name} - ${_formatPrice(cartItem.food.price)}"
      );
      if (cartItem.selectedAddons.isNotEmpty){
        receipt.writeln("  Add-ons: ${_formatAddons(cartItem.selectedAddons)}");
      }
      receipt.writeln();
    }

    receipt.writeln("---------------");
    receipt.writeln();
    receipt.writeln("Total Items: ${getTotalItems()}");
    receipt.writeln("Total Price: ${_formatPrice(getTotalPrice())}");

    return receipt.toString();
  }

  // format double value into  money
  String _formatPrice(double price){
    return "\$${price.toStringAsFixed(2)}";
  }

  // format list of addons into a string summary
  String _formatAddons(List<Addon> Addons){
    return Addons
        .map((addon) => "${addon.name} (${_formatPrice(addon.price)})")
        .join(", ");
  }
}