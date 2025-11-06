import "package:donut_app/utils/smoothie_tile.dart";
import "package:flutter/material.dart";

class SmoothieTab extends StatelessWidget {
  final void Function(
    String name,
    double price,
    String imagePath,
    String provider,
  )
  onAddToCart;

  SmoothieTab({super.key, required this.onAddToCart});

  //Lista de pianos
  final List pianoOnSale = [
    //nombre, precio, color, imagen, proveedor
    ['Piano de Cola', '100', Colors.brown, "lib/images/pia1.png", 'Yamaha'],
    ['Piano Vertical', '89', Colors.red, "lib/images/pia2.png.", 'Kawai'],
    ['Piano Digital', '95', Colors.blue, "lib/images/pia3.png", "Roland"],
    [
      'Teclado Electrónico',
      '75',
      Colors.purple,
      "lib/images/pia4.png",
      'Casio',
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
      itemCount: pianoOnSale.length,
      itemBuilder: (context, index) {
        // Espacio interno/margen de cada tile
        return Padding(
          padding: const EdgeInsets.all(6.0),
          child: SmoothieTile(
            smoothieFlavor: pianoOnSale[index][0],
            smoothiePrice: pianoOnSale[index][1],
            smoothieColor: pianoOnSale[index][2],
            smoothieImagePath: pianoOnSale[index][3],
            smoothieProvider: pianoOnSale[index][4],
            onAddToCart: () {
              onAddToCart(
                pianoOnSale[index][0],
                double.parse(pianoOnSale[index][1]),
                pianoOnSale[index][3],
                pianoOnSale[index][4],
              );
            },
          ),
        );
      },
    );
  }
}
