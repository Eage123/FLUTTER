import 'package:flutter/material.dart';
import 'package:immo_vente/controllers/auth_controller.dart';
import 'package:immo_vente/controllers/property_controller.dart';
import 'package:immo_vente/views/login_view.dart';
import 'package:provider/provider.dart';



class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthController(),
        ),
        ChangeNotifierProvider(
          create: (_) => PropertyController()..fetchProperties(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: LoginView(),
      ),
    );
  }
}