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

dynamic generateMessages(
  List<MessagesRecord> messages,
  String newMessage,
) {
  List<Map<String, String>> msgs = [];
  messages.forEach((element) {
    msgs.add({
      "role": element.user == "ChatGPT" ? "assistant" : "user",
      "content": element.message!
    });
  });

  msgs.add({"role": "user", "content": newMessage});

  return jsonEncode(msgs);
}

String? generateParsedWhiskyData() {
  return '{"whiskyName":"Ardbeg Uigeadail","globalRating":"4.7 / 5","whiskyClass":"Single Malt","country":"Scotland","officialLink":"https://www.ardbeg.com","distilleryFounded":"1815","type":"Peated Scotch","abv":"54.2%","productionYear":"2022","distillationMethod":"Pot Still","barrelType":"Ex-Bourbon Cask","agingTime":"10 years","tastingNotes":"Smoky, peaty, hints of chocolate and spice","flavorProfile":"Peat smoke, espresso, black pepper","finish":"Long, spicy, and dry","nose":"Smoke, vanilla, dried fruits","palate":"Peat smoke, espresso, black pepper","recommendedPairing":"Dark chocolate or smoked meats","interestingFacts":"Ardbeg has produced whisky since 1815."}';
}
