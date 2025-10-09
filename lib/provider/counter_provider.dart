import 'package:flutter/foundation.dart';

class CounterProvider with ChangeNotifier {
 int _counter = 0;

 // Getter untuk mengakses state dari luar
 int get counter => _counter;

 // Method untuk mengubah state
 void incrementCounter() {
  _counter++;
  notifyListeners(); // Beri tahu widget yang mendengarkan!
 }
}