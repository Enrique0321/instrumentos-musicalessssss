import "package:donut_app/utils/burguer_tile.dart";
import "package:flutter/material.dart";

class BurgerTab extends StatelessWidget {
  final void Function(
    String name,
    double price,
    String imagePath,
    String provider,
  )
  onAddToCart;

  BurgerTab({super.key, required this.onAddToCart});

  //Lista de baterías
  final List drumOnSale = [
    //nombre, precio, color, imagen, proveedor
    ['Batería Acústica', '100', Colors.brown, "lib/images/1937.jpg", 'Pearl'],
    [
      'Batería Electrónica',
      '89',
      Colors.red,
      "lib/images/85399993_10007010.png",
      'Roland',
    ],
    ['Batería Profesional', '95', Colors.blue, "lib/images/pro.png", "Yamaha"],
    [
      'Batería Compacta',
      '75',
      Colors.purple,
      "lib/images/compatas.png",
      'Tama',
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
      itemCount: drumOnSale.length,
      itemBuilder: (context, index) {
        // Espacio interno/margen de cada tile
        return Padding(
          padding: const EdgeInsets.all(6.0),
          child: BurguerTile(
            burgerFlavor: drumOnSale[index][0],
            burgerPrice: drumOnSale[index][1],
            burgerColor: drumOnSale[index][2],
            burgerImagePath: drumOnSale[index][3],
            burgerProvider: drumOnSale[index][4],
            onAddToCart: () {
              onAddToCart(
                drumOnSale[index][0],
                double.parse(drumOnSale[index][1]),
                drumOnSale[index][3],
                drumOnSale[index][4],
              );
            },
          ),
        );
      },
    );
  }
}
