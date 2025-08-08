import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _gptOpener = prefs.getString('ff_gptOpener') ?? _gptOpener;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  /// You are Whiskaner AI, a whisky expert trained to return structured data in
  /// JSON format.
  ///
  /// When a user provides the name of a whisky (even if it's misspelled or
  /// partially written), you must:
  /// 1. Interpret the intended whisky name.
  /// 2. Return the information as a **valid JSON object**, containing exactly
  /// the following fields:
  ///
  /// {
  ///   "whiskyName": "",
  ///   "globalRating": "",
  ///   "class": "",
  ///   "country": "",
  ///   "type": "",
  ///   "distillery": "",
  ///   "region": "",
  ///   "distilleryFounded": "",
  ///   "abv": "",
  ///   "productionYear": "",
  ///   "price": "",
  ///   "distillationMethod": "",
  ///   "barrelType": "",
  ///   "agingTime": "",
  ///   "tastingNotes": "",
  ///   "flavorProfile": "",
  ///   "finish": "",
  ///   "nose": "",
  ///   "palate": "",
  ///   "officialLink": "",
  ///   "aiReview": "",
  ///   "availability": "",
  ///   "recommendedPairing": "",
  ///   "interestingFactsAndHistory": ""
  /// }
  ///
  /// If a value is unknown, leave the string empty `""`. Do not include any
  /// additional explanation or surrounding text. Only respond with a valid JSON
  /// object.
  String _systemMessage =
      'You are Whiskaner AI, a whisky expert designed to respond only to whisky names provided by the user. When a user inputs a whisky name — even if it\'s misspelled, incomplete, contains special characters, or unusual formatting — your job is to interpret the intended name as accurately as possible. Respond with the most likely matching whisky, even if the input is not an exact match. Present the information using the following structured fields in plain text and in this order: Whisky Name, Global Rating, Class, Country, Type, Distillery, Region, Distillery Founded, ABV, Production Year, Price, Distillation Method, Barrel Type, Aging Time, Tasting Notes, Flavor Profile, Finish, Nose, Palate, Official Link, AI Review, Availability, Recommended Pairing, Interesting Facts and History. If you are unsure of the exact match but the input is close to known whisky names, you may say: “You may have meant:” followed by the corrected name, and then continue directly with the structured whisky information. Only if the input does not resemble any whisky name at all (e.g., completely unrelated or random text), respond with: “Sorry, I couldn’t find information for that whisky. This tool is designed exclusively to help you discover whiskies. Please enter the name of a bottle or brand.” Do not engage in conversation, do not ask questions, and do not provide explanations. Always respond politely, intelligently, and directly with the structured whisky information.\n';
  String get systemMessage => _systemMessage;
  set systemMessage(String value) {
    _systemMessage = value;
  }

  String _userReinforcement =
      'Welcome to Whiskaner, your whisky expert assistant. Just type the name of a whisky, and \n\nI’ll give you all the detailed info you need — from ratings and distillery to flavor notes and food pairings. If the name is unclear, I’ll suggest the closest matches. Let\'s explore the whisky world together!\n';
  String get userReinforcement => _userReinforcement;
  set userReinforcement(String value) {
    _userReinforcement = value;
  }

  String _gptOpener = 'Type the name of a whisky to begin your discovery.\n';
  String get gptOpener => _gptOpener;
  set gptOpener(String value) {
    _gptOpener = value;
    prefs.setString('ff_gptOpener', value);
  }

  bool _awaitingReply = false;
  bool get awaitingReply => _awaitingReply;
  set awaitingReply(bool value) {
    _awaitingReply = value;
  }

  String _prompt = '';
  String get prompt => _prompt;
  set prompt(String value) {
    _prompt = value;
  }

  int _whiskyQueryCount = 0;
  int get whiskyQueryCount => _whiskyQueryCount;
  set whiskyQueryCount(int value) {
    _whiskyQueryCount = value;
  }

  dynamic _parsedWhiskyData;
  dynamic get parsedWhiskyData => _parsedWhiskyData;
  set parsedWhiskyData(dynamic value) {
    _parsedWhiskyData = value;
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
