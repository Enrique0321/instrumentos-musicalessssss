import 'package:flutter/material.dart';

class SmoothieTile extends StatelessWidget {
  final String smoothieFlavor;
  final String smoothiePrice;
  final dynamic smoothieColor;
  final String smoothieImagePath;
  final String smoothieProvider;
  final VoidCallback? onAddToCart;

  //constructor
  const SmoothieTile({
    super.key,
    required this.smoothieFlavor,
    required this.smoothiePrice,
    required this.smoothieColor,
    required this.smoothieImagePath,
    required this.smoothieProvider,
    this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: smoothieColor[50],
        borderRadius: BorderRadius.circular(24.0),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: smoothieColor[100],
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                  ),
                ),
                padding: const EdgeInsets.symmetric(
                  vertical: 8,
                  horizontal: 18,
                ),
                child: Text(
                  "\$$smoothiePrice",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: smoothieColor[800],
                  ),
                ),
              ),
            ],
          ),
          //Imágen de la dona
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 12),
            child: Image.asset(smoothieImagePath),
          ),
          //Nombre de la dona
          Text(
            smoothieFlavor,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          //Tienda de la dona
          Text(smoothieProvider, style: TextStyle(color: Colors.grey[600])),
          //Botones
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                //favorito
                Icon(Icons.favorite, color: Colors.pink[400]),
                //agregar
                TextButton(
                  onPressed: onAddToCart,
                  child: Text(
                    'Add',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
