import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:training_flutter/widgets/ColorListView.dart';

class BalanceScreen extends StatelessWidget {

  const BalanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Balance")),
        body: Column(
          children: [
            Expanded( // Ensures GridView takes available space
              child: ColorListview(initialColor: "#FF6900", onColorSelected: (color){
                print(color);
              }),
            ),
          ],
        )

    );
  }
}
