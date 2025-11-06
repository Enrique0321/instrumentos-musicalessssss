import 'package:donut_app/utils/donut_tile.dart';
import 'package:flutter/material.dart';

class DonutTab extends StatelessWidget {
  final void Function(
    String name,
    double price,
    String imagePath,
    String provider,
  )
  onAddToCart;

  DonutTab({super.key, required this.onAddToCart});

  //Lista de guitarras
  final List guitarOnSale = [
    //nombre, precio, color, imagen, proveedor
    ['Guitarra Acústica', '100', Colors.brown, "lib/images/acus.png", 'Fender'],
    ['Guitarra Eléctrica', '89', Colors.red, "lib/images/elec.png", 'Gibson'],
    ['Guitarra Clásica', '95', Colors.blue, "lib/images/class.png", "Yamaha"],
    [
      'Guitarra Electroacústica',
      '75',
      Colors.purple,
      "lib/images/eelctascu.png",
      'Ibanez',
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
      itemCount: guitarOnSale.length,
      itemBuilder: (context, index) {
        // Espacio interno/margen de cada tile
        return Padding(
          padding: const EdgeInsets.all(6.0),
          child: DonutTile(
            donutFlavor: guitarOnSale[index][0],
            donutPrice: guitarOnSale[index][1],
            donutColor: guitarOnSale[index][2],
            donutImagePath: guitarOnSale[index][3],
            donutProvider: guitarOnSale[index][4],
            onAddToCart: () {
              onAddToCart(
                guitarOnSale[index][0],
                double.parse(guitarOnSale[index][1]),
                guitarOnSale[index][3],
                guitarOnSale[index][4],
              );
            },
          ),
        );
      },
    );
  }
}
