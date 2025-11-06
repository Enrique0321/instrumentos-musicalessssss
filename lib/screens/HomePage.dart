import 'package:donut_app/models/cart_provider.dart';
import 'package:donut_app/screens/LoginPage.dart';
import 'package:donut_app/tab/burger_tab.dart';
import 'package:donut_app/tab/donut_tab.dart';
import 'package:donut_app/tab/pancake_tab.dart';
import 'package:donut_app/tab/pizza_tab.dart';
import 'package:donut_app/tab/smoothie_tab.dart';
import 'package:donut_app/utils/my_tab.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Widget> myTabs = [
    //Guitarra
    const MyTab(icon: Icons.music_note, text: "Guitarra"),
    //Batería
    const MyTab(icon: Icons.graphic_eq, text: "Batería"),
    //Piano
    const MyTab(icon: Icons.piano, text: "Piano"),
    //Violín
    const MyTab(icon: Icons.queue_music, text: "Violín"),
    //Saxofón
    const MyTab(icon: Icons.library_music, text: "Saxofón"),
  ];

  void _logout(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Cerrar Sesión'),
          content: const Text('¿Estás seguro de que deseas cerrar sesión?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
              },
              child: const Text('Cancelar'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
                // Limpiar el carrito antes de cerrar sesión
                Provider.of<CartProvider>(context, listen: false).clearCart();
                // Navegar al login
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (context) => const LoginPage()),
                  (route) => false,
                );
              },
              child: const Text(
                'Cerrar Sesión',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CartProvider(),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          //Ícono de la izquierda - Menú
          leading: Builder(
            builder: (context) => IconButton(
              icon: Icon(Icons.menu, color: Colors.grey[800]),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            ),
          ),
          //Ícono de la derecha
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 24.0),
              child: Icon(Icons.person),
            ),
          ],
        ),
        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              const DrawerHeader(
                decoration: BoxDecoration(color: Colors.pink),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Icon(Icons.music_note, size: 48, color: Colors.white),
                    SizedBox(height: 8),
                    Text(
                      'Tienda de Instrumentos',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              ListTile(
                leading: const Icon(Icons.home),
                title: const Text('Inicio'),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.shopping_cart),
                title: const Text('Carrito'),
                onTap: () {
                  Navigator.pop(context);
                  // Aquí puedes agregar navegación al carrito detallado
                },
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.logout, color: Colors.red),
                title: const Text(
                  'Cerrar Sesión',
                  style: TextStyle(color: Colors.red),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _logout(context);
                },
              ),
            ],
          ),
        ),
        body: DefaultTabController(
          length: myTabs.length,
          child: Column(
            children: [
              //Texto principal
              const Padding(
                padding: EdgeInsets.only(left: 24.0),
                child: Row(
                  children: [
                    Text("Quiero ", style: TextStyle(fontSize: 24)),
                    Text(
                      "comprar",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        //Subrayado
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ],
                ),
              ),

              //Pestañas (TabBar)
              TabBar(tabs: myTabs),

              //Contenido de las pestañas (TabBarView)
              Expanded(
                child: Builder(
                  builder: (tabContext) {
                    return TabBarView(
                      children: [
                        DonutTab(
                          onAddToCart:
                              (
                                String name,
                                double price,
                                String imagePath,
                                String provider,
                              ) {
                                final cart = Provider.of<CartProvider>(
                                  context,
                                  listen: false,
                                );
                                cart.addItem(name, price, imagePath, provider);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('$name agregado al carrito'),
                                    duration: const Duration(seconds: 1),
                                  ),
                                );
                              },
                        ),
                        BurgerTab(
                          onAddToCart:
                              (
                                String name,
                                double price,
                                String imagePath,
                                String provider,
                              ) {
                                final cart = Provider.of<CartProvider>(
                                  context,
                                  listen: false,
                                );
                                cart.addItem(name, price, imagePath, provider);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('$name agregado al carrito'),
                                    duration: const Duration(seconds: 1),
                                  ),
                                );
                              },
                        ),
                        SmoothieTab(
                          onAddToCart:
                              (
                                String name,
                                double price,
                                String imagePath,
                                String provider,
                              ) {
                                final cart = Provider.of<CartProvider>(
                                  context,
                                  listen: false,
                                );
                                cart.addItem(name, price, imagePath, provider);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('$name agregado al carrito'),
                                    duration: const Duration(seconds: 1),
                                  ),
                                );
                              },
                        ),
                        PancakeTab(
                          onAddToCart:
                              (
                                String name,
                                double price,
                                String imagePath,
                                String provider,
                              ) {
                                final cart = Provider.of<CartProvider>(
                                  context,
                                  listen: false,
                                );
                                cart.addItem(name, price, imagePath, provider);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('$name agregado al carrito'),
                                    duration: const Duration(seconds: 1),
                                  ),
                                );
                              },
                        ),
                        PizzaTab(
                          onAddToCart:
                              (
                                String name,
                                double price,
                                String imagePath,
                                String provider,
                              ) {
                                final cart = Provider.of<CartProvider>(
                                  context,
                                  listen: false,
                                );
                                cart.addItem(name, price, imagePath, provider);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('$name agregado al carrito'),
                                    duration: const Duration(seconds: 1),
                                  ),
                                );
                              },
                        ),
                      ],
                    );
                  },
                ),
              ),
              //Carrito
              Consumer<CartProvider>(
                builder: (context, cart, child) {
                  return Container(
                    color: Colors.white,
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 28),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${cart.itemCount} ${cart.itemCount == 1 ? 'Artículo' : 'Artículos'} | \$${cart.totalPrice.toStringAsFixed(2)}',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Text(
                                'Gastos de envío incluidos',
                                style: TextStyle(fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.pink,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 12,
                            ),
                          ),
                          onPressed: cart.itemCount > 0
                              ? () {
                                  // Aquí puedes agregar navegación a una pantalla de carrito detallada
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'Carrito: ${cart.itemCount} artículos - Total: \$${cart.totalPrice.toStringAsFixed(2)}',
                                      ),
                                    ),
                                  );
                                }
                              : null,
                          child: const Text(
                            'Ver Carrito',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
