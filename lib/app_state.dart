import 'package:flutter/material.dart';
import '/backend/backend.dart';
import '/backend/api_requests/api_manager.dart';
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

  bool _balanceRefreshFlag = false;
  bool get balanceRefreshFlag => _balanceRefreshFlag;
  set balanceRefreshFlag(bool value) {
    _balanceRefreshFlag = value;
  }

  DateTime? _selectedMonth;
  DateTime? get selectedMonth => _selectedMonth;
  set selectedMonth(DateTime? value) {
    _selectedMonth = value;
  }
}
