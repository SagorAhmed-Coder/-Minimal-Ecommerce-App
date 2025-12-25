import 'package:flutter/material.dart';
import 'package:minimal_ecommerce_app/model/product.dart';
import 'package:minimal_ecommerce_app/model/shop.dart';
import 'package:provider/provider.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<Shop>().userCart;

    void deleteFromCart(Product product){
      showDialog(context: context, builder: (context) => AlertDialog(
        content: Text('Are you Sure to delete this item',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
        actions: [
          MaterialButton(onPressed: (){
            Navigator.pop(context);
          },child: Text('Cancel'),),
          MaterialButton(onPressed: (){
            context.read<Shop>().removeItemFromCart(product);
            Navigator.pop(context);
          },child: Text('Delete'),),
        ],
        ),
      );
    }
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(backgroundColor: Colors.transparent),
      body: Consumer<Shop>(
        builder: (context, value, child) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Cart', style: TextStyle(fontSize: 35,fontWeight: FontWeight.bold,color: Colors.grey.shade700)),
                Text('Check your cart before buying',style: TextStyle(color: Colors.grey.shade700),),
                Expanded(
                  child: ListView.builder(
                    itemCount: cart.length,
                    itemBuilder: (context, index) {
                      final item = cart[index];
                      return Container(
                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        margin: EdgeInsets.only(top: 15,bottom: 10),
                        padding: EdgeInsets.only(top: 10, bottom: 10),
                        child: ListTile(
                          leading: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(5),
                            ),
                            padding: EdgeInsets.all(8),
                            child: Image.asset(item.imagePath),
                          ),
                          title: Text(item.name,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
                          subtitle: Text("\$${item.price}",style: TextStyle(color: Colors.grey.shade700,fontWeight: FontWeight.w600),),
                          trailing: IconButton(
                            onPressed: () => deleteFromCart(item),
                            icon: Icon(Icons.delete_forever_outlined,color: Colors.grey.shade700,),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
