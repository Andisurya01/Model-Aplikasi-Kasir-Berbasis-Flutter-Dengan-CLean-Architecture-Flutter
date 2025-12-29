// import 'package:flutter/material.dart';

// class DateRangePickerExample extends StatefulWidget {
//   const DateRangePickerExample({super.key});

//   @override
//   State<DateRangePickerExample> createState() => _DateRangePickerExampleState();
// }

// class _DateRangePickerExampleState extends State<DateRangePickerExample> {
//   DateTimeRange? selectedRange;

//   Future<void> _pickDateRange(BuildContext context) async {
//     final DateTime now = DateTime.now();

//     final DateTimeRange? picked = await showDateRangePicker(
//       context: context,
//       firstDate: DateTime(now.year - 5), // batas minimal
//       lastDate: DateTime(now.year + 5),  // batas maksimal
//       initialDateRange: selectedRange ??
//           DateTimeRange(
//             start: now.subtract(const Duration(days: 7)),
//             end: now,
//           ),
//       builder: (context, child) {
//         return Theme(
//           data: Theme.of(context).copyWith(
//             colorScheme: ColorScheme.light(
//               primary: Colors.blue, // warna header
//               onPrimary: Colors.white, // warna teks header
//               onSurface: Colors.black, // warna teks tanggal
//             ),
//             textButtonTheme: TextButtonThemeData(
//               style: TextButton.styleFrom(
//                 foregroundColor: Colors.blue, // warna tombol OK/Cancel
//               ),
//             ),
//           ),
//           child: child!,
//         );
//       },
//     );

//     if (picked != null) {
//       setState(() {
//         selectedRange = picked;
//       });
//     }
//   }

// }
