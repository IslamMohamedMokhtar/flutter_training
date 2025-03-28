import 'package:flutter/material.dart';
import 'package:training_flutter/widgets/circular_icon.dart';

class EmptyStateWidget extends StatelessWidget {
  final VoidCallback onPressed;

  const EmptyStateWidget({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: double.infinity,
        child: ColoredBox(
          color: Colors.grey,
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircularIconOffline(
                  backGroundColor: Colors.orange.withAlpha(90),
                  icon: Icons.ac_unit,
                  iconColor: Colors.orange,
                  hasBorder: false,
                ),
                Text("data"),
                Text(
                  "descriptionsssssssssssssssssssssssssssssssssss ssssssssss",
                  textAlign: TextAlign.center,
                ),
                ElevatedButton(onPressed: onPressed, child: Text("Click Me")),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
