import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DateRangeDropdown extends StatefulWidget {
  const DateRangeDropdown({super.key});

  @override
  State<DateRangeDropdown> createState() => _DateRangeDropdownState();
}

class _DateRangeDropdownState extends State<DateRangeDropdown> {
  DateTime? firstDate;
  DateTime? lastDate;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    firstDate = now;
    lastDate = now;
  }

  Future<void> _pickDateRange() async {
    // final DateTime now = DateTime.now();
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2000), // batas minimal
      lastDate: DateTime(2100), // batas maksimal
      initialDateRange: DateTimeRange(
        start: firstDate!,
        end: lastDate!,
      ),
    );

    if (picked != null) {
      setState(() {
        firstDate = picked.start;
        lastDate = picked.end;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('dd MMM yyyy');

    String displayText;
    if (firstDate != null && lastDate != null) {
      if (firstDate!.isAtSameMomentAs(lastDate!)) {
        displayText = dateFormat.format(firstDate!);
      } else {
        displayText =
            "${dateFormat.format(firstDate!)} - ${dateFormat.format(lastDate!)}";
      }
    } else {
      displayText = "Pilih tanggal";
    }

    return DropdownButtonFormField<String>(
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
        labelText: "Tanggal",
      ),
      value: displayText,
      items: [
        DropdownMenuItem(
          value: displayText,
          child: Text(displayText),
        )
      ],
      onChanged: (_) async {
        await _pickDateRange();
      },
    );
  }
}
