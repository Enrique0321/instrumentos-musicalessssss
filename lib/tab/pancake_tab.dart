import "package:donut_app/utils/pancake_tile.dart";
import "package:flutter/material.dart";

class PancakeTab extends StatelessWidget {
  final void Function(
    String name,
    double price,
    String imagePath,
    String provider,
  )
  onAddToCart;

  PancakeTab({super.key, required this.onAddToCart});

  //Lista de violines
  final List violinOnSale = [
    //nombre, precio, color, imagen, proveedor
    [
      'Violín Clásico',
      '100',
      Colors.brown,
      "lib/images/descarga.png",
      'Stradivarius',
    ],
    ['Violín Estudiantil', '89', Colors.red, "lib/images/estu.png", 'Yamaha'],
    [
      'Violín Profesional',
      '95',
      Colors.blue,
      "lib/images/descarga2.png",
      "Cremona",
    ],
    [
      'Violín Eléctrico',
      '75',
      Colors.purple,
      "lib/images/electejbhjs.png",
      'NS Design',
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
      itemCount: violinOnSale.length,
      itemBuilder: (context, index) {
        // Espacio interno/margen de cada tile
        return Padding(
          padding: const EdgeInsets.all(6.0),
          child: PancakeTile(
            pancakeFlavor: violinOnSale[index][0],
            pancakePrice: violinOnSale[index][1],
            pancakeColor: violinOnSale[index][2],
            pancakeImagePath: violinOnSale[index][3],
            pancakeProvider: violinOnSale[index][4],
            onAddToCart: () {
              onAddToCart(
                violinOnSale[index][0],
                double.parse(violinOnSale[index][1]),
                violinOnSale[index][3],
                violinOnSale[index][4],
              );
            },
          ),
        );
      },
    );
  }
}
