import 'package:flutter/material.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          DrawerHeader(child: Icon(Icons.shopping_cart,size: 100,color: Theme.of(context).colorScheme.inversePrimary,)),
          MyListTile(
            tile: 'Home',
            icon: Icon(Icons.home),
            onTap: (){
              Navigator.pop(context);
            },
          ),
          MyListTile(
            tile: 'Cart',
            icon: Icon(Icons.shopping_cart),
            onTap: (){
              Navigator.pushNamed(context, '/cart-page');
            },
          ),
          MyListTile(
            tile: 'Exit',
            icon: Icon(Icons.logout),
            onTap: (){
              Navigator.pushNamed(context, '/');
            },
          ),
        ],
      ),
    );
  }
}

class MyListTile extends StatelessWidget {
  final String tile;
  final Widget icon;
  final void Function()? onTap;
  const MyListTile({
    super.key,
    required this.tile,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: icon,
      title: Text(tile),
      onTap: onTap,
    );
  }
}
