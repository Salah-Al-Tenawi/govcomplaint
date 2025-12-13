// import 'package:flutter/material.dart';
// import 'package:search_choices/search_choices.dart';

// // نستخدم النوع العام T لمرونة أكبر
// class CustomDropdown<T> extends StatelessWidget {
//   final List<T> items; // العناصر المحلية (إذا لم نستخدم async)
//   final T? selectedItem;
//   final String labelText;
//   final String? hintText;
//   final EdgeInsetsGeometry? padding;
//   final bool showSearchBox;
//   final ValueChanged<T?>? onChanged;
//   final Future<List<T>>? futureItems; // بيانات من API
//   final String Function(T)? itemAsString; // تحويل العنصر لنص للعرض
//   final bool Function(T, T)? compareFn; // دالة للمقارنة
  
//   const CustomDropdown({
//     Key? key,
//     this.selectedItem,
//     required this.items,
//     this.hintText,
//     this.padding,
//     this.showSearchBox = true, // البحث مفترض في search_choices
//     this.onChanged,
//     this.futureItems, // نستخدم Future مباشرة
//     this.itemAsString,
//     this.compareFn,
//     required this.labelText,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: padding ?? EdgeInsets.zero,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             labelText,
//             style: TextStyle(
//               fontSize: 16,
//               fontWeight: FontWeight.w500,
//               color: Colors.grey[700],
//             ),
//           ),
//           SizedBox(height: 8),
//           Container(
//             decoration: BoxDecoration(
//               color: Colors.grey[200],
//               borderRadius: BorderRadius.circular(4),
//               border: Border.all(color: Colors.grey[400]),
//             ),
//             child: SearchChoices.single(
//               // العناصر: إما Future من API أو القائمة المحلية
//               futureSearchFn: futureItems != null
//                   ? (String filter) async {
//                       // يمكننا استخدام filter للبحث على السيرفر
//                       final data = await futureItems!;
//                       // فلترة محلية (أو يمكن إرسال filter للAPI)
//                       if (filter.isEmpty) return data;
//                       return data.where((item) {
//                         final text = itemAsString != null 
//                             ? itemAsString!(item) 
//                             : item.toString();
//                         return text.toLowerCase().contains(filter.toLowerCase());
//                       }).toList();
//                     }
//                   : null,
//               items: futureItems == null
//                   ? items.map((item) {
//                       final displayText = itemAsString != null 
//                           ? itemAsString!(item) 
//                           : item.toString();
//                       return DropdownMenuItem<T>(
//                         value: item,
//                         child: Text(displayText),
//                       );
//                     }).toList()
//                   : [],
//               value: selectedItem,
//               hint: Text(
//                 hintText ?? "Select an item",
//                 style: TextStyle(color: Colors.grey[600]),
//               ),
//               searchHint: "Type to search...",
//               onChanged: onChanged,
//               isExpanded: true,
//               underline: Container(), // إزالة الخط السفلي الافتراضي
//               icon: Icon(Icons.arrow_drop_down, color: Colors.grey[700]),
//               dialogBox: false, // يعرض القائمة مباشرة (ليس في dialog)
//               menuConstraints: BoxConstraints.tight(Size.fromHeight(350)),
//               selectedValueWidgetFn: (item) {
//                 if (item == null) return Container();
//                 final displayText = itemAsString != null 
//                     ? itemAsString!(item) 
//                     : item.toString();
//                 return Padding(
//                   padding: EdgeInsets.all(12),
//                   child: Text(
//                     displayText,
//                     style: TextStyle(fontSize: 16),
//                   ),
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }