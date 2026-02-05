import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

class SettingsProvider with ChangeNotifier {
  double _fontSize = 18.0;
  bool _stayAwake = false;
  String? _lastReadTitle;
  String _fontFamily = 'Jameel Noori Nastaleeq';

  // Getters
  double get fontSize => _fontSize;
  bool get stayAwake => _stayAwake;
  String? get lastReadTitle => _lastReadTitle;
  String get fontFamily => _fontFamily;

  SettingsProvider() {
    loadSettings();
  }

  Future<void> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    _fontSize = prefs.getDouble('fontSize') ?? 18.0;
    _stayAwake = prefs.getBool('stayAwake') ?? false;
    _lastReadTitle = prefs.getString('lastRead');
    _fontFamily = prefs.getString('fontFamily') ?? 'Jameel Noori Nastaleeq';
    
    if (_stayAwake) {
      WakelockPlus.enable();
    } else {
      WakelockPlus.disable();
    }
    
    notifyListeners();
  }
  
  Future<void> setLastRead(String title) async {
    _lastReadTitle = title;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('lastRead', title);
    // No notify needed usually, but ok
  }

  Future<void> setFontFamily(String family) async {
    _fontFamily = family;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('fontFamily', family);
    notifyListeners();
  }


  Future<void> setFontSize(double size) async {
    _fontSize = size;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('fontSize', size);
    notifyListeners();
  }

  Future<void> setStayAwake(bool value) async {
    _stayAwake = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('stayAwake', value);
    
    if (value) {
      WakelockPlus.enable();
    } else {
      WakelockPlus.disable();
    }
    
    notifyListeners();
  }
}
