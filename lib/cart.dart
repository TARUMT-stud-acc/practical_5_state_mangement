import 'package:flutter/material.dart';
import 'package:practical_5_state_mangement/main.dart';
import 'cart_provider.dart';
import 'package:provider/provider.dart';
import 'item.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text('Cart'),
        ),
        body: const Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            CartListWidget()
          ],
        ),
      );
  }
}

class CartListWidget extends StatefulWidget {
  const CartListWidget({super.key});

  @override
  State<CartListWidget> createState() => _CartListWidgetState();
}

class _CartListWidgetState extends State<CartListWidget> {
  @override
  Widget build(BuildContext context) {
    return Consumer<CartProvider>(
        builder: (context, cart, child){
          return cart.itemList.isNotEmpty ?
              ListView.separated(
                  padding: EdgeInsets.all(8.0),
                  scrollDirection: Axis.vertical,
                  shrinkWrap: true,
                  itemBuilder: (BuildContext context, int index){
                    return CartItem(index: index, item: cart.itemList[index]);
                  },
                  separatorBuilder: (BuildContext context, int index)=> Divider(),
                  itemCount: cart.itemList.length)
           :const Center(child: Text('Cart is empty'));
        });
  }
}
class CartItem extends StatelessWidget {
  final int index;
  final Item item;
  const CartItem({super.key, required this.index, required this.item});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text('$item'),
        Expanded(child: SizedBox()),
        TextButton(onPressed: (){
          Provider.of<CartProvider>(context, listen: false).remove(item);

        }, child: const Text('Remove'))
      ],
    );
  }
}

