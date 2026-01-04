import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'report_widget.dart' show ReportWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ReportModel extends FlutterFlowModel<ReportWidget> {
  ///  Local state fields for this page.

  int openning = 0;

  int totalincome = 0;

  int totalexpenses = 0;

  int closingbalance = 0;

  int beforeplus = 0;

  int beforeminus = 0;

  DateTime? reportDate;

  ///  State fields for stateful widgets in this page.

  DateTime? datePicked;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}

  /// Action blocks.
  Future balances(BuildContext context) async {
    ApiCallResponse? apiQueryResult;
    ApiCallResponse? apiQueryResult2;

    apiQueryResult = await FinanceQueryCall.call(
      query:
          '(date,lt,exactDate,${dateTimeFormat("y", FFAppState().selectedMonth)}-${dateTimeFormat("MM", FFAppState().selectedMonth)}-01)',
    );

    if ((apiQueryResult?.succeeded ?? true)) {
      beforeplus = valueOrDefault<int>(
        functions.sumList(FinanceQueryCall.plusList(
          (apiQueryResult?.jsonBody ?? ''),
        )!
            .toList()),
        0,
      );
      beforeminus = valueOrDefault<int>(
        functions.sumList(FinanceQueryCall.minusList(
          (apiQueryResult?.jsonBody ?? ''),
        )!
            .toList()),
        0,
      );
      openning = beforeplus - beforeminus;
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'something wenr woe',
            style: TextStyle(
              color: FlutterFlowTheme.of(context).primaryText,
            ),
          ),
          duration: Duration(milliseconds: 4000),
          backgroundColor: FlutterFlowTheme.of(context).secondary,
        ),
      );
    }

    apiQueryResult2 = await FinanceQueryCall.call(
      query:
          '(added_month,eq,${dateTimeFormat("MMMM", FFAppState().selectedMonth)})',
    );

    if ((apiQueryResult2?.succeeded ?? true)) {
      totalincome = functions.sumList(FinanceQueryCall.plusList(
        (apiQueryResult2?.jsonBody ?? ''),
      )!
          .toList());
      totalexpenses = functions.sumList(FinanceQueryCall.minusList(
        (apiQueryResult2?.jsonBody ?? ''),
      )!
          .toList());
      closingbalance = openning + (totalincome - totalexpenses);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'something wenr woe',
            style: TextStyle(
              color: FlutterFlowTheme.of(context).primaryText,
            ),
          ),
          duration: Duration(milliseconds: 4000),
          backgroundColor: FlutterFlowTheme.of(context).secondary,
        ),
      );
    }
  }

  Future calculateReport(BuildContext context) async {
    List<FinanceRecord>? financeList;
    List<FinanceRecord>? financeList1;

    financeList = await queryFinanceRecordOnce(
      queryBuilder: (financeRecord) => financeRecord.where(
        'date_code',
        isLessThan: dateTimeFormat("yMM", FFAppState().selectedMonth),
      ),
    );
    openning = valueOrDefault<int>(
      functions.calculateSum(
          financeList
              ?.map((e) => valueOrDefault<int>(
                    e.plus,
                    0,
                  ))
              .toList()
              ?.toList(),
          financeList
              ?.map((e) => valueOrDefault<int>(
                    e.minus,
                    0,
                  ))
              .toList()
              ?.toList()),
      0,
    );
    financeList1 = await queryFinanceRecordOnce(
      queryBuilder: (financeRecord) => financeRecord.where(
        'date_code',
        isEqualTo: dateTimeFormat("yMM", FFAppState().selectedMonth),
      ),
    );
    totalincome = valueOrDefault<int>(
      functions.calculateSumOneList(financeList1
          ?.map((e) => valueOrDefault<int>(
                e.plus,
                0,
              ))
          .toList()
          ?.toList()),
      0,
    );
    totalexpenses = valueOrDefault<int>(
      functions.calculateSumOneList(financeList1
          ?.map((e) => valueOrDefault<int>(
                e.minus,
                0,
              ))
          .toList()
          ?.toList()),
      0,
    );
    closingbalance = valueOrDefault<int>(
      openning + (totalincome - totalexpenses),
      0,
    );
  }
}
