import 'package:flutter/material.dart';

class ManageStoragePage extends StatelessWidget {
  const ManageStoragePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Manage Storage")),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        child: Text("data"),
      ),
    );
  }
}
