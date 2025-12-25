
import 'package:flutter/material.dart';
import 'package:minimal_ecommerce_app/model/product.dart';
import 'package:minimal_ecommerce_app/model/shop.dart';
import 'package:minimal_ecommerce_app/utils/my_drawer.dart';
import 'package:minimal_ecommerce_app/utils/product_tile.dart';
import 'package:provider/provider.dart';

class ShopPage extends StatelessWidget {
  const ShopPage({super.key});


  @override
  Widget build(BuildContext context) {
    final product = context.watch<Shop>().allProduct;
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
       appBar: AppBar(
         centerTitle: true,
         backgroundColor: Colors.transparent,
         actions: [
           Icon(Icons.shopping_cart,color: Colors.grey.shade700,)
         ],
         actionsPadding: EdgeInsets.only(right: 14),
       ),
       drawer: MyDrawer(),
       body: Consumer<Shop>(
         builder: (context, value, child) {
           return ListView(
             children: [
             Padding(
               padding: const EdgeInsets.only(left: 20,top: 20),
               child: Text('Shop',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 40,color: Colors.grey.shade800),),
             ),
             Padding(
               padding: const EdgeInsets.only(left: 20),
               child: Text('Pick from a selected list of premium products',style: TextStyle(fontWeight: FontWeight.bold,color: Colors.grey.shade700),),
             ),
             SizedBox(
             height: 550,
             child: ListView.builder(
               scrollDirection: Axis.horizontal,
               itemCount: product.length,
               itemBuilder: (context, index) {
                 Product eachProduct = product[index];
                 return ProductTile(product: eachProduct);
               },
             ),
             )
             ],
           );
         },
       ),
    );
  }
}
