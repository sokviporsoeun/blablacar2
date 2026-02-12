import 'package:flutter/material.dart';
import 'ui/screens/ride_pref/ride_pref_screen.dart';
import 'ui/theme/theme.dart';
import 'package:device_preview/device_preview.dart';

void main() => runApp(
    DevicePreview(
      enabled: true,
      tools:[
        ...DevicePreview.defaultTools
      ],
      builder: (context)=>MyApp()
    )
  );


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      home: Scaffold(body: RidePrefScreen()),
    );
  }
}
