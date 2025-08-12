import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/add_item_provider.dart';

class CustomDropdown extends StatelessWidget {
  final List<String> items;
  final int dropdownNumber;

  CustomDropdown({required this.items, required this.dropdownNumber});

  @override
  Widget build(BuildContext context) {
    return Consumer<DropdownProvider>(
      builder: (context, dropdownProvider, child) {
        String? selectedItem;
        Function(String?)? setSelectedItem;

        // Decide which dropdown we are handling
        if (dropdownNumber == 1) {
          selectedItem = dropdownProvider.selectedItem1;
          setSelectedItem = dropdownProvider.setSelectedItem1;
        } else {
          selectedItem = dropdownProvider.selectedItem2;
          setSelectedItem = dropdownProvider.setSelectedItem2;
        }

        return Container(
          decoration: BoxDecoration(
            color:Color.fromRGBO(233, 235, 240, 1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 18.0),
            child: DropdownButton<String>(
              isExpanded: true,
              value: selectedItem ?? items[0], // Set default to first item
              hint: Text('Select an item'),
              icon: Icon(Icons.arrow_drop_down_outlined),
              iconSize: 24,
              elevation: 16,
              style: TextStyle(color: Colors.black),
              dropdownColor: Color.fromRGBO(233, 235, 240, 1),
              underline: SizedBox.shrink(),
              onChanged: (String? newValue) {
                setSelectedItem!(newValue); // Update the selected item
              },
              items: items.map<DropdownMenuItem<String>>(
                    (String item) {
                  return DropdownMenuItem<String>(
                    value: item,
                    child: Text(item),
                  );
                },
              ).toList(),
            ),
          ),
        );
      },
    );
  }
}


// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../provider/add_item_provider.dart';
//
// class CustomDropdown extends StatelessWidget {
//   final List<String> items;
//
//   CustomDropdown({required this.items});
//
//   @override
//   Widget build(BuildContext context) {
//     // Get the selected item from the provider
//    // final selectedItem = Provider.of<DropdownProvider>(context).selectedItem;
//     return
//       Consumer<DropdownProvider>(
//         builder: (context, DropdownProvider, child)
//     {
//     return
//       Container(  decoration: BoxDecoration(
//         color: Colors.grey[200], // Gray background for the selected item box
//         borderRadius: BorderRadius.circular(8), // Optional: rounded corners
//       ),
//         child:
//         Padding(
//           padding:  EdgeInsets.symmetric(horizontal: 18.0),
//           child: DropdownButton<String>(
//           isExpanded: true,
//
//           value: ItemDropdownProvider.selectedItem,
//           hint: Text('Select an item'),
//           icon: Icon(Icons.arrow_drop_down_outlined),
//           iconSize: 24,
//           elevation: 16,
//           style: TextStyle(color: Colors.black),
//           dropdownColor: Color.fromRGBO(233, 235, 240, 1),
//             underline: SizedBox.shrink(), // This removes the underline
//           onChanged: (String? newValue) {
//             DropdownProvider.setSelectedItem(newValue);
//             // Update the selected item using the provider
//           //  Provider.of<DropdownProvider>(context, listen: false).setSelectedItem(newValue);
//           },
//           items: items.map<DropdownMenuItem<String>>(
//                 (String item) {
//               return DropdownMenuItem<String>(
//
//                 value: item,
//                 child: Text(item),
//               );
//             },
//           ).toList(),
//               ),
//         ),
//       );});
//   }
// }
