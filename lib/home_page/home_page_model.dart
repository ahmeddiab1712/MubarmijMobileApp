import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/create_transaction_widget.dart';
import '/components/emp_widget.dart';
import '/components/modal_profile_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'home_page_widget.dart' show HomePageWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class HomePageModel extends FlutterFlowModel<HomePageWidget> {
  ///  Local state fields for this page.

  double? plus;

  double? minus;

  int? balance;

  int currentIndex = 0;

  int refreshflag = 1;

  List<int> plusList = [];
  void addToPlusList(int item) => plusList.add(item);
  void removeFromPlusList(int item) => plusList.remove(item);
  void removeAtIndexFromPlusList(int index) => plusList.removeAt(index);
  void insertAtIndexInPlusList(int index, int item) =>
      plusList.insert(index, item);
  void updatePlusListAtIndex(int index, Function(int) updateFn) =>
      plusList[index] = updateFn(plusList[index]);

  List<int> minusList = [];
  void addToMinusList(int item) => minusList.add(item);
  void removeFromMinusList(int item) => minusList.remove(item);
  void removeAtIndexFromMinusList(int index) => minusList.removeAt(index);
  void insertAtIndexInMinusList(int index, int item) =>
      minusList.insert(index, item);
  void updateMinusListAtIndex(int index, Function(int) updateFn) =>
      minusList[index] = updateFn(minusList[index]);

  DateTime? mydate;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in HomePage widget.
  List<FinanceRecord>? financeList;
  // Stores action output result for [Firestore Query - Query a collection] action in HomePage widget.
  int? financeCount;
  // Stores action output result for [Firestore Query - Query a collection] action in IconButton widget.
  List<CategoryRecord>? catList;
  // Stores action output result for [Firestore Query - Query a collection] action in IconButton widget.
  List<CustomersRecord>? custList;
  DateTime? datePicked;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}

  /// Action blocks.
  Future getTotalBalance(BuildContext context) async {}
}
