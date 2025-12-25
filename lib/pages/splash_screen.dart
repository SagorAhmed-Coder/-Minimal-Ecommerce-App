import 'package:flutter/material.dart';
import 'package:minimal_ecommerce_app/utils/my_button.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.trolley,size: 150,color: Theme.of(context).colorScheme.inversePrimary,),
            Text('Minimal Shop',style: TextStyle(fontSize: 35,fontWeight: FontWeight.bold),),
            Text('Premium quality product here..',style: TextStyle(color: Theme.of(context).colorScheme.inversePrimary),),
            const SizedBox(height: 20,),
            MyButton(
              onTap: () => Navigator.pushNamed(context, '/shop_page'),
              icon: Icon(Icons.arrow_forward),
            ),
          ],
        ),
      ),
    );
  }
}
