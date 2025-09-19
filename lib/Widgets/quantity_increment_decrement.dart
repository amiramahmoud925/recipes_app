import 'package:flutter/material.dart';

class QuantityIncrementDecrement extends StatelessWidget {
  final int currentNumber;
  final Function() OnAdd;
  final Function() OnRemove;

  const QuantityIncrementDecrement({super.key,
    required this.currentNumber,
    required this.OnAdd, required this.OnRemove});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          border: Border.all(width: 2.5 ,color: Colors.grey.shade300)
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(onPressed: OnRemove,
                icon: Icon(Icons.remove)),
            SizedBox(width: 10,),
            Text("$currentNumber" , style: TextStyle(
              fontSize: 16 , fontWeight: FontWeight.bold
            ),),
            SizedBox(width: 10,),
            IconButton(onPressed: OnAdd,
                icon: Icon(Icons.add)),
          ],
        ),
      ),
    );
  }
}
