import 'package:aidoctor/chatScreen.dart';
import 'package:aidoctor/pages/Welcomepage.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  await Supabase.initialize(
    url: 'https://ctfuhfbotzgtzviruxnv.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImN0ZnVoZmJvdHpndHp2aXJ1eG52Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTYzNzA3NTUsImV4cCI6MjA3MTk0Njc1NX0.ZBO0SITmzzBsimgRFX3qnXtKbyCG4i9JSui7bXNczds',
  );
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AI Doctor',
      
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const Welcomepage(),
    );
  }
}
