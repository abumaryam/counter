import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}
// Widget paling atas yang memiliki state
class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}
class _HomePageState extends State<HomePage> {
  String userName = "Dian Prawira"; // <-- State ada di sini

  @override
  Widget build(BuildContext context) {
    // State 'userName' harus dioper ke CustomAppBar
    return CustomAppBar(userName: userName);
  }
}

// Widget perantara. Dia tidak butuh 'userName',
// tapi terpaksa menerimanya untuk dioper lagi ke bawah.
class CustomAppBar extends StatelessWidget {
  final String userName; // <-- Terpaksa menerima ini
  const CustomAppBar({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
        // 'userName' dioper lagi ke widget yang benar-benar butuh.
        actions: [WelcomeMessage(userName: userName)],
      ),
      body: const Center(child: Text("Konten Halaman")),
    );
  }
}

// Widget inilah yang sebenarnya butuh state 'userName'.
class WelcomeMessage extends StatelessWidget {
  final String userName;
  const WelcomeMessage({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 16.0),
      child: Center(child: Text("Halo, $userName")),
    );
  }
}
