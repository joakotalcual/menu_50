import 'package:flutter/material.dart';
import 'dart:async';

void main() {
  runApp(MenuApp());
}

class MenuApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Menú Interactivo",
      theme: ThemeData(
        primarySwatch: Colors.pink,
        fontFamily: 'Poppins',
      ),
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final PageController _pageController = PageController();
  final PageController _pageController2 = PageController();
  int _currentPage = 0;
  int _currentPage2 = 0;
  Timer? _timer;
  Timer? _timer2;

  final anuncios = [
    "🔧 Soldaduras y herrería",
    "⚡ Electricista a domicilio",
    "🛠 Plomería y reparaciones",
    "📦 Mensajería y envíos",
  ];
  final temporada = [
    "🍞 Pan de muerto con nutella",
    "🎂 Frappe de chocolate abuelita",
    "🏵️🍓 Pan de muerto con fresa",
  ];

  @override
  void initState() {
    super.initState();
    // Auto-slide cada 3 segundos
    _timer = Timer.periodic(const Duration(seconds: 5), (Timer timer) {
      if (_currentPage < anuncios.length - 1) {
        _currentPage++;
      } else {
        _currentPage = 0;
      }
      _pageController.animateToPage(
        _currentPage,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeIn,
      );
    });
    _timer2 = Timer.periodic(const Duration(seconds: 5), (Timer timer) {
      if (_currentPage2 < temporada.length - 1) {
        _currentPage2++;
      } else {
        _currentPage2 = 0;
      }
      _pageController2.animateToPage(
        _currentPage2,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeIn,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _timer2?.cancel();
    _pageController.dispose();
    _pageController2.dispose();
    super.dispose();
  }

  // 🔹 Categorías principales
  final categorias = [
    {
      "nombre": "Frappes de la 50",
      "icono": Icons.local_drink,
      "ruta": FrappesPage()
    },
    {"nombre": "K-Bites", "icono": Icons.fastfood, "ruta": KBitesPage()}
    // {"nombre": "De Temporada", "icono": Icons.star, "ruta": TemporadaPage()},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("🍓 Menú Interactivo")),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 🔹 Carrusel de anuncios
            Container(
              height: 120,
              margin: const EdgeInsets.symmetric(vertical: 10),
              child: PageView.builder(
                controller: _pageController,
                itemCount: anuncios.length,
                itemBuilder: (context, index) {
                  return promoCard(anuncios[index]);
                },
              ),
            ),
            Container(
              height: 120,
              margin: const EdgeInsets.symmetric(vertical: 10),
              child: PageView.builder(
                controller: _pageController2,
                itemCount: temporada.length,
                itemBuilder: (context, index) {
                  return promoCard(temporada[index]);
                },
              ),
            ),
            // 🔹 Categorías
            GridView.builder(
              padding: const EdgeInsets.all(10),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: categorias.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 1,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemBuilder: (context, index) {
                var cat = categorias[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => cat["ruta"] as Widget),
                    );
                  },
                  child: Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20)),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(cat["icono"] as IconData,
                            size: 50, color: Colors.pink),
                        const SizedBox(height: 10),
                        Text(cat["nombre"] as String,
                            style: const TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                );
              },
            ),

            // 🔹 Zona de juegos
            const SizedBox(height: 20),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                padding:
                    const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
              ),
              icon: const Icon(Icons.videogame_asset),
              label: const Text("🎮 Zona Kids"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => JuegosPage()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget promoCard(String texto) {
    return Card(
      color: Colors.pinkAccent,
      margin: const EdgeInsets.symmetric(horizontal: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Center(
        child: Text(texto,
            style: const TextStyle(color: Colors.white, fontSize: 18),
            textAlign: TextAlign.center),
      ),
    );
  }
}

class FrappesPage extends StatelessWidget {
  final productos = [
    {"nombre": "Frappe de Fresa", "precio": "\$50", "icono": Icons.icecream},
    {
      "nombre": "Smoothie Tropical",
      "precio": "\$45",
      "icono": Icons.local_cafe
    },
    {"nombre": "Timbas", "precio": "\$40", "icono": Icons.emoji_food_beverage},
    {"nombre": "Machacado", "precio": "\$30", "icono": Icons.cake},
    {"nombre": "Diablito", "precio": "\$35", "icono": Icons.local_bar},
  ];

  @override
  Widget build(BuildContext context) {
    return buildMenuPage("Frappes & Más", productos);
  }
}

class KBitesPage extends StatelessWidget {
  final productos = [
    {
      "nombre": "Banderilla de Queso",
      "precio": "\$35",
      "icono": Icons.fastfood
    },
    {
      "nombre": "Waffle con Nutella",
      "precio": "\$60",
      "icono": Icons.breakfast_dining
    },
  ];

  @override
  Widget build(BuildContext context) {
    return buildMenuPage("K-Bites", productos);
  }
}

// class TemporadaPage extends StatelessWidget {
//   final productos = [
//     {"nombre": "Pan de Muerto Relleno", "precio": "\$70", "icono": Icons.cake},
//     {"nombre": "Frappe Navideño", "precio": "\$65", "icono": Icons.local_drink},
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return buildMenuPage("De Temporada", productos);
//   }
// }

// 🔹 Página genérica para mostrar productos con nombre y precio
Widget buildMenuPage(String titulo, List productos) {
  return Scaffold(
    appBar: AppBar(title: Text(titulo)),
    body: GridView.builder(
      padding: const EdgeInsets.all(10),
      itemCount: productos.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemBuilder: (context, index) {
        var p = productos[index];
        return Card(
          elevation: 4,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(p["icono"], size: 50, color: Colors.pink),
              const SizedBox(height: 10),
              Text(p["nombre"],
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center),
              const SizedBox(height: 5),
              Text(p["precio"],
                  style: TextStyle(fontSize: 14, color: Colors.grey[700])),
            ],
          ),
        );
      },
    ),
  );
}

class JuegosPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("🎮 Zona Kids")),
      body: const Center(
        child: Text(
          "Aquí van los minijuegos 🎲 (rompecabezas, memoria, etc.)",
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
