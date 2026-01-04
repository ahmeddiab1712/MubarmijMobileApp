import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'home_page_widget.dart' show HomePageWidget;
import 'package:flutter/material.dart';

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
