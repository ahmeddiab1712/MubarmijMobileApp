import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/auth/firebase_auth/auth_util.dart';

int? calculateSum(
  List<int>? list1,
  List<int>? list2,
) {
  // I need to make function to take two int list as argument and sum the all item in first list then sum the item in second list then get the difference between them and return int of the difference
  if (list1 == null || list2 == null) {
    return 0;
  }

  int sum1 = list1.fold(0, (prev, element) => prev + element);
  int sum2 = list2.fold(0, (prev, element) => prev + element);

  return (sum1 - sum2);
}

int? calculateSumOneList(List<int>? list1) {
  // I need to make function to take two int list as argument and sum the all item in first list then sum the item in second list then get the difference between them and return int of the difference
  if (list1 == null) {
    return 0;
  }

  int sum1 = list1.fold(0, (prev, element) => prev + element);

  return (sum1);
}

int sumList(List<int> numberList) {
  if (numberList == null || numberList.isEmpty) {
    return 0;
  }
  return numberList.fold(0, (sum, value) => sum + value);
}
