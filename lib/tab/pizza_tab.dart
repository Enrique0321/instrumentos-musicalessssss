import "package:donut_app/utils/pizza_tile.dart";
import "package:flutter/material.dart";

class PizzaTab extends StatelessWidget {
  final void Function(
    String name,
    double price,
    String imagePath,
    String provider,
  )
  onAddToCart;

  PizzaTab({super.key, required this.onAddToCart});

  //Lista de saxofones
  final List saxophoneOnSale = [
    //nombre, precio, color, imagen, proveedor
    ['Saxofón Alto', '100', Colors.brown, "lib/images/1.png", 'Yamaha'],
    ['Saxofón Tenor', '89', Colors.red, "lib/images/aaaa.png", 'Selmer'],
    ['Saxofón Soprano', '95', Colors.blue, "lib/images/3qqq.png", "Yanagisawa"],
    [
      'Saxofón Barítono',
      '75',
      Colors.purple,
      "lib/images/4ddddd.png",
      'Keilwerth',
    ],
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      // Espacio alrededor del grid (márgenes laterales / superior-inferior)
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),

      //Se encarga de acomodar los elementos dentro del grid
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        //Número de columnas
        crossAxisCount: 2,
        childAspectRatio: 1 / 1.4,
        // Espacio vertical entre filas
        mainAxisSpacing: 12,
        // Espacio horizontal entre columnas
        crossAxisSpacing: 12,
      ),
      itemCount: saxophoneOnSale.length,
      itemBuilder: (context, index) {
        // Espacio interno/margen de cada tile
        return Padding(
          padding: const EdgeInsets.all(6.0),
          child: PizzaTile(
            pizzaFlavor: saxophoneOnSale[index][0],
            pizzaPrice: saxophoneOnSale[index][1],
            pizzaColor: saxophoneOnSale[index][2],
            pizzaImagePath: saxophoneOnSale[index][3],
            pizzaProvider: saxophoneOnSale[index][4],
            onAddToCart: () {
              onAddToCart(
                saxophoneOnSale[index][0],
                double.parse(saxophoneOnSale[index][1]),
                saxophoneOnSale[index][3],
                saxophoneOnSale[index][4],
              );
            },
          ),
        );
      },
    );
  }
}
