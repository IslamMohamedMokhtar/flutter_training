import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

import '../model/slidable_view_data.dart';

class SlidableWidget extends StatelessWidget {
  final List<SlidableViewData> actions;
  final Widget view;
  const SlidableWidget({super.key, required this.actions, required this.view});

  @override
  Widget build(BuildContext context) {
    return Slidable(
      key: const ValueKey('single-item'),
      endActionPane: ActionPane(
        motion: const ScrollMotion(),
        children: actions.map((actionData) {
          return SlidableAction(
            onPressed: (_) => actionData.onAction(),
            backgroundColor: actionData.color,
            foregroundColor: Colors.white,
            label: actionData.title,
            icon: actionData.iconData,
          );
        }).toList(),
      ),
      child: view,
    );
  }
}
