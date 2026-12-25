import 'package:flutter/material.dart'
    show ChangeNotifier, Color, Colors, VoidCallback;
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  List<String> _selectedIngredients = [];
  List<String> get selectedIngredients => _selectedIngredients;
  set selectedIngredients(List<String> value) {
    _selectedIngredients = value;
  }

  void addToSelectedIngredients(String value) {
    selectedIngredients.add(value);
  }

  void removeFromSelectedIngredients(String value) {
    selectedIngredients.remove(value);
  }

  void removeAtIndexFromSelectedIngredients(int index) {
    selectedIngredients.removeAt(index);
  }

  void updateSelectedIngredientsAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    selectedIngredients[index] = updateFn(_selectedIngredients[index]);
  }

  void insertAtIndexInSelectedIngredients(int index, String value) {
    selectedIngredients.insert(index, value);
  }

  List<String> _selectedEquipment = [];
  List<String> get selectedEquipment => _selectedEquipment;
  set selectedEquipment(List<String> value) {
    _selectedEquipment = value;
  }

  void addToSelectedEquipment(String value) {
    selectedEquipment.add(value);
  }

  void removeFromSelectedEquipment(String value) {
    selectedEquipment.remove(value);
  }

  void removeAtIndexFromSelectedEquipment(int index) {
    selectedEquipment.removeAt(index);
  }

  void updateSelectedEquipmentAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    selectedEquipment[index] = updateFn(_selectedEquipment[index]);
  }

  void insertAtIndexInSelectedEquipment(int index, String value) {
    selectedEquipment.insert(index, value);
  }
}
