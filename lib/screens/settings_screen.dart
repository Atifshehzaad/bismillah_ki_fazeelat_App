import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/settings_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ترتیبات (Settings)'),
      ),
      body: Consumer<SettingsProvider>(
        builder: (context, settings, child) {
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const Text(
                'فانٹ سائز (Font Size)',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                textAlign: TextAlign.right,
              ),
              Slider(
                value: settings.fontSize,
                min: 14.0,
                max: 30.0,
                divisions: 8,
                label: settings.fontSize.round().toString(),
                onChanged: (value) {
                  settings.setFontSize(value);
                },
              ),
              Text(
                'Sample Text / نمونہ متن',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: settings.fontSize, fontFamily: 'Jameel Noori Nastaleeq'),
              ),
              const Divider(height: 40),
              ListTile(
                 title: const Text('فونٹ اسٹائل (Font Style)', textAlign: TextAlign.right),
                 trailing: DropdownButton<String>(
                   value: settings.fontFamily,
                   items: ['Jameel Noori Nastaleeq', 'Arial', 'Roboto'].map((String value) {
                     return DropdownMenuItem<String>(
                       value: value,
                       child: Text(value),
                     );
                   }).toList(),
                   onChanged: (newValue) {
                     if (newValue != null) {
                       settings.setFontFamily(newValue);
                     }
                   },
                 ),
              ),
              const Divider(height: 20),
              SwitchListTile(
                title: const Text('پڑھتے وقت اسکرین آن رکھیں (Stay Awake)', textAlign: TextAlign.right),
                value: settings.stayAwake,
                onChanged: (value) {
                  settings.setStayAwake(value);
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
