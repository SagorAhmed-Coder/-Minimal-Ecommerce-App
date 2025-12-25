import 'package:flutter/material.dart';
import 'package:minimal_ecommerce_app/model/product.dart';
import 'package:minimal_ecommerce_app/model/shop.dart';
import 'package:provider/provider.dart';

class ProductTile extends StatelessWidget {
  final Product product;
  const ProductTile({super.key,required this.product});
  
 
  @override
  Widget build(BuildContext context) {
    void addProduct(){
      showDialog(context: context, builder: (context) => AlertDialog(
        content: Text('Are you Sure to add this on your cart',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
        actions: [
          MaterialButton(onPressed: (){
            Navigator.pop(context);
          },child: Text('Cancel'),),
          MaterialButton(onPressed: (){
            context.read<Shop>().addProductToCart(product);
            Navigator.pop(context);
          },child: Text('Add'),),
        ],
      ),);
    }
    return Container(
    width: 300,
    decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.primary,
      borderRadius: BorderRadius.circular(12),
    ),
    padding: EdgeInsets.all(22),
    margin: EdgeInsets.only(right: 15,top: 20,left: 15),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AspectRatio(
          aspectRatio: 1,
          child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.secondary,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(25.0),
                child: Image.asset(product.imagePath,height: 200,),
              )),
        ),
        const SizedBox(height: 12,),
        Text(product.name,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 30),),
        const SizedBox(height: 10,),
        Padding(
          padding: const EdgeInsets.only(right: 60),
          child: Text(product.description,style: TextStyle(fontWeight: FontWeight.w500,color: Colors.grey),),
        ),
        Spacer(),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("\$${product.price.toString()}",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20,),),
            GestureDetector(
              onTap: () => addProduct(),
              child: Container(
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade200)
                ),
                padding: EdgeInsets.all(15),
                child: Icon(Icons.add),
              ),
            )
          ],
        ),
      ],
    ),
    );
  }
}
