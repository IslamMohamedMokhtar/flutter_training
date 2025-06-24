import 'package:flutter/material.dart';

import '../../utils/app_router.dart';
import '../../widgets/GradientButton.dart';

class LeaveRequestScreen extends StatefulWidget {
  const LeaveRequestScreen({Key? key}) : super(key: key);

  @override
  State<LeaveRequestScreen> createState() => _LeaveRequestScreenState();
}

class _LeaveRequestScreenState extends State<LeaveRequestScreen> {
  int selectedType = 1;
  String leaveType = 'Schedule';
  List<String> leaveTypeList = ['Schedule', 'WFH'];
  DateTime? startDate;
  DateTime? endDate;
  final TextEditingController reasonController = TextEditingController();

  Future<void> _selectDate(BuildContext context, bool isStart) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        if (isStart) {
          startDate = picked;
        } else {
          endDate = picked;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => AppRouter.router.pop(context),
        ),
        title: const Text('send leave request'),
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 24),
            // Toggle buttons
            Row(
              children: [
                _buildTypeButton('Day off', 1),
                const SizedBox(width: 16),
                _buildTypeButton('Comp off', 2),
              ],
            ),
            const SizedBox(height: 16),
            const Text("Leave Type"),
            const SizedBox(height: 16),
            Container(
              width: double.infinity, // ensures full width of parent
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8),
              ),
              child: DropdownButton<String>(
                value: leaveType,
                isExpanded: true,
                underline: const SizedBox(),
                items:
                    leaveTypeList.map((item) {
                      return DropdownMenuItem<String>(
                        value: item,
                        child: Text(item),
                      );
                    }).toList(),
                selectedItemBuilder: (BuildContext context) {
                  return leaveTypeList.map((item) {
                    return Row(
                      children: [
                        Text(item),
                        const SizedBox(width: 8),
                        Text.rich(
                          TextSpan(
                            children: [
                              const TextSpan(
                                text: '2',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              const TextSpan(text: '/14 Days/year'),
                            ],
                          ),
                        ),
                      ],
                    );
                  }).toList();
                },
                onChanged: (String? newValue) {
                  setState(() {
                    leaveType = newValue!;
                  });
                },
              ),
            ),
            const SizedBox(height: 16),
            // Date pickers
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Left Column for Leave Type and Start Date
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Leave Type"),
                      const SizedBox(height: 16),
                      _buildDateField(
                        startDate,
                        () => _selectDate(context, true),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("End"),
                      const SizedBox(height: 16),
                      _buildDateField(
                        endDate,
                            () => _selectDate(context, false),
                      ),
                    ],
                  ),
                )
              ],
            ),
            const SizedBox(height: 16),
            // Comp off message
            if (selectedType == 2)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  'Comp off request is for 1 day',
                  style: TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            if (selectedType == 2) const SizedBox(height: 16),
            // Reason
            const Text('Reason'),
            const SizedBox(height: 8),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8),
              ),
              child: TextField(
                controller: reasonController,
                maxLines: 3,
                decoration: const InputDecoration(
                  hintText: 'Reason',
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.all(12),
                ),
              ),
            ),
            const SizedBox(height: 32),
            GradientButton(
              text: "Request day off",
              onPressed: () {
                AppRouter.router.pop();
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTypeButton(String text, int type) {
    final bool isSelected = selectedType == type;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedType = type;
          });
        },
        child: Container(
          height: 48,
          decoration: BoxDecoration(
            border: Border.all(
              color: isSelected ? Colors.pink : Colors.grey.shade300,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.calendar_today, color: Colors.pink),
              const SizedBox(width: 8),
              Text(
                text,
                style: TextStyle(
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDateField(DateTime? date, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                date == null
                    ? 'DD,MM,YYYY'
                    : '${date.day.toString().padLeft(2, '0')},${date.month.toString().padLeft(2, '0')},${date.year}',
                style: const TextStyle(fontSize: 14),
              ),
            ),
            const Icon(Icons.calendar_today, size: 18, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
