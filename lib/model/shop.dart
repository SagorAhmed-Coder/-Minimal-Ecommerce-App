import 'package:flutter/cupertino.dart';
import 'package:minimal_ecommerce_app/model/product.dart';

class Shop extends ChangeNotifier{
  //list of product
  final List<Product> _product = [
    Product(name: 'wrist watch', price: 34.3, description: 'Best for your men fashion shows up a little bad and the meaning for the man is down', imagePath: 'assets/images/wrist-watch.png'),
    Product(name: 'LED Tv', price: 12.3, description: 'Best for your men fashion title bad and the  best view on the tap', imagePath: 'assets/images/monitor.png'),
    Product(name: 'Black Hudey', price:10.3, description: 'Best for your men fashion  men fashion title bad and the meaning for title', imagePath: 'assets/images/winter-clothes.png'),
    Product(name: 'Jersey', price: 32.3, description: 'Best for your men fashion  man the greatest ever fashion  men fashion title ', imagePath: 'assets/images/jersey.png'),
  ];
  //user cart
  final List<Product> _userCart =[];
  //get product
  List<Product> get allProduct => _product;
  //get user cart
  List<Product> get userCart => _userCart;
  //add item to cart
  void addProductToCart(Product product){
    _userCart.add(product);
    notifyListeners();
  }
  //remove item to cart
  void removeItemFromCart(Product product){
    _userCart.remove(product);
    notifyListeners();
  }
}