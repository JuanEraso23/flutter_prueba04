import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool like = false;

  void cambiarImagenes() {
    setState(() {
      like = !like;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Material Components"),
        backgroundColor: Colors.red,
        actions: [
          IconButton(
            icon: Icon(
              like ? Icons.favorite : Icons.favorite_border,
            ),
            onPressed: cambiarImagenes,
          ),
        ],
      ),

      drawer: const Drawer(
        child: Column(
          children: [
            DrawerHeader(
              child: Center(
                child: Text(
                  "Menú de navegación",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Texto en primer línea",
            ),

            Text(
              "35",
              style: Theme.of(context).textTheme.displayLarge,
            ),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Image.asset(
                  like
                      ? 'assets/images/3.jpg'
                      : 'assets/images/1.png',
                  width: 120,
                ),
                Image.asset(
                  like
                      ? 'assets/images/4.png'
                      : 'assets/images/2.jpg',
                  width: 120,
                ),
              ],
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.red,
        onPressed: cambiarImagenes,
        child: Icon(
          like ? Icons.favorite : Icons.favorite_border,
        ),
      ),

      floatingActionButtonLocation:
      FloatingActionButtonLocation.centerDocked,

      bottomNavigationBar: const BottomAppBar(
        color: Colors.red,
        shape: CircularNotchedRectangle(),
        child: SizedBox(
          height: 50,
        ),
      ),
    );
  }
}