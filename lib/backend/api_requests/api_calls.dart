import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/foundation.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

class FinanceCall {
  static Future<ApiCallResponse> call({
    String? title = '',
    String? description = '',
    String? date = '',
    String? addedBy = '',
    String? uid = '',
    String? category = '',
    String? subCategory = '',
    String? addedMonth = '',
    int? plus,
    int? minus,
    String? type = '',
  }) async {
    final ffApiRequestBody = '''
[
  {
    "Title": "${escapeStringForJson(title)}",
    "plus": ${plus},
    "minus": ${minus},
    "description": "${escapeStringForJson(description)}",
    "date": "${escapeStringForJson(date)}",
    "added_by": "${escapeStringForJson(addedBy)}",
    "uid": "${escapeStringForJson(uid)}",
    "category": "${escapeStringForJson(category)}",
    "sub_category": "${escapeStringForJson(subCategory)}",
    "added_month": "${escapeStringForJson(addedMonth)}",
    "type": "${escapeStringForJson(type)}"
  }
]''';
    return ApiManager.instance.makeApiCall(
      callName: 'finance',
      apiUrl: 'https://app.nocodb.com/api/v2/tables/my89n9mezjclgy3/records',
      callType: ApiCallType.POST,
      headers: {
        'xc-token': '5z-Fxi5bmMM3i8-i5_m9nIuKG2ZF2ixcLkOxD3yC',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static List<int>? id(dynamic response) => (getJsonField(
        response,
        r'''$[:].Id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
}

class FinanceRecordCall {
  static Future<ApiCallResponse> call() async {
    return ApiManager.instance.makeApiCall(
      callName: 'financeRecord',
      apiUrl: 'https://app.nocodb.com/api/v2/tables/my89n9mezjclgy3/records',
      callType: ApiCallType.GET,
      headers: {
        'xc-token': '5z-Fxi5bmMM3i8-i5_m9nIuKG2ZF2ixcLkOxD3yC',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static List<int>? id(dynamic response) => (getJsonField(
        response,
        r'''$[:].Id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  static List<int>? totalplus(dynamic response) => (getJsonField(
        response,
        r'''$.list[:].plus''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  static List<int>? totalminus(dynamic response) => (getJsonField(
        response,
        r'''$.list[:].minus''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
}

class FinanceQueryCall {
  static Future<ApiCallResponse> call({
    String? query = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'financeQuery',
      apiUrl: 'https://app.nocodb.com/api/v2/tables/my89n9mezjclgy3/records',
      callType: ApiCallType.GET,
      headers: {
        'xc-token': '5z-Fxi5bmMM3i8-i5_m9nIuKG2ZF2ixcLkOxD3yC',
      },
      params: {
        'where': query,
        'sort': "-Id",
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static List<int>? plusList(dynamic response) => (getJsonField(
        response,
        r'''$.list[:].plus''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  static List<int>? minusList(dynamic response) => (getJsonField(
        response,
        r'''$.list[:].minus''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
}

class DeleteFinanceCall {
  static Future<ApiCallResponse> call({
    int? id,
  }) async {
    final ffApiRequestBody = '''
{
  "Id": ${id}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'deleteFinance',
      apiUrl: 'https://app.nocodb.com/api/v2/tables/my89n9mezjclgy3/records',
      callType: ApiCallType.DELETE,
      headers: {
        'xc-token': '5z-Fxi5bmMM3i8-i5_m9nIuKG2ZF2ixcLkOxD3yC',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: true,
    );
  }
}

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _toEncodable(dynamic item) {
  if (item is DocumentReference) {
    return item.path;
  }
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}

String? escapeStringForJson(String? input) {
  if (input == null) {
    return null;
  }
  return input
      .replaceAll('\\', '\\\\')
      .replaceAll('"', '\\"')
      .replaceAll('\n', '\\n')
      .replaceAll('\t', '\\t');
}
