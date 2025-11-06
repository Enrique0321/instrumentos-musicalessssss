import 'package:flutter/material.dart';

class PizzaTile extends StatelessWidget {
  final String pizzaFlavor;
  final String pizzaPrice;
  final dynamic pizzaColor;
  final String pizzaImagePath;
  final String pizzaProvider;
  final VoidCallback? onAddToCart;

  //constructor
  const PizzaTile({
    super.key,
    required this.pizzaFlavor,
    required this.pizzaPrice,
    required this.pizzaColor,
    required this.pizzaImagePath,
    required this.pizzaProvider,
    this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: pizzaColor[50],
        borderRadius: BorderRadius.circular(24.0),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: pizzaColor[100],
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
                  "\$$pizzaPrice",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: pizzaColor[800],
                  ),
                ),
              ),
            ],
          ),
          //Imágen de la dona
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 12),
            child: Image.asset(pizzaImagePath),
          ),
          //Nombre de la dona
          Text(
            pizzaFlavor,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          //Tienda de la dona
          Text(pizzaProvider, style: TextStyle(color: Colors.grey[600])),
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
