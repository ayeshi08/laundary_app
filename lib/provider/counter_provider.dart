// Step 1: Create a CounterProvider that extends ChangeNotifier
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// class CounterProvider with ChangeNotifier {
//   int _counter = 0;

  // int get counter => _counter;

  // Increment the counter
  // void increment() {
  //   _counter++;
  //   notifyListeners();
  // }
  //
  // // Decrement the counter
  // void decrement() {
  //   _counter--;
  //   notifyListeners();
  // }
// }
final Counter = StateProvider<int>((ref)
{
  return 0 ;
});