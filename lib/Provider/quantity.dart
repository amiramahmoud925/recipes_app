import 'package:flutter/material.dart';

class QuantityProvider extends ChangeNotifier{

  int _currentNumber = 1;
  int get currentNumber => _currentNumber;

  void OnAdd(){
    _currentNumber ++;
    notifyListeners();
  }

  void OnRemove(){
    if(_currentNumber > 1) {
      _currentNumber --;
      notifyListeners();
    }
  }

  void Reset(){
    _currentNumber = 1 ;
    notifyListeners();
  }
}