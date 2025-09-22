import 'package:flutter/material.dart';

class CartPage extends StatefulWidget {
  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final List<Map<String, dynamic>> allItems = [
    {"name": "Misir Ali Omnibus", "writer": "Humayun Ahmed", "price": 12.0},
    {"name": "Himu Omnibus", "writer": "Humayun Ahmed", "price": 15.0},
    {"name": "Byomkesh Bakshi Omnibus", "writer": "Sharadindu Bandyopadhyay", "price": 8.0},
    {"name": "Parijat Bakshi Omnibus", "writer": "Sharadindu Bandyopadhyay", "price": 25.0},
    {"name": "Feluda Omnibus", "writer": "Satyajit Ray", "price": 18.0},
    {"name": "Eken Babu Omnibus", "writer": "Suvasish Mukhopadhyay", "price": 10.0},
    {"name": "Professor Shonku Omnibus", "writer": "Satyajit Ray", "price": 9.0},
    {"name": "Kakababu Series", "writer": "Sunil Gangopadhyay", "price": 20.0},
  ];
  final List<Map<String, dynamic>> cartItems = [];

  void addToCart(Map<String, dynamic> item) {
    if (!cartItems.contains(item)) {
      setState(() {
        cartItems.add(item);
      });
    }
  }

  void removeFromCart(Map<String, dynamic> item) {
    setState(() {
      cartItems.remove(item);
    });
  }
  double get totalPrice {
    return cartItems.fold(0.0, (sum, item) => sum + (item["price"] as double));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink.shade50,
      appBar: AppBar(
        title: Row(
          children: [
            Icon(Icons.shopping_cart, color: Color(0xFF4E2E1E)), // Deep brown
            SizedBox(width: 8),
            Text(
              "Your Cart",
              style: TextStyle(color: Color(0xFF4E2E1E)), // Deep brown
            ),
          ],
           ),
        backgroundColor: const Color.fromARGB(255, 211, 189, 196),
        iconTheme: IconThemeData(color: Color(0xFF4E2E1E)), // Deep brown
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              "Available Items",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 8),
            Expanded(
              child: GridView.builder(
                itemCount: allItems.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 2.5,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemBuilder: (context, index) {
                  final item = allItems[index];
                  final inCart = cartItems.contains(item);
                  return Card(
                    color: inCart
                        ? Colors.pinkAccent.shade100
                        : Colors.pink.shade100,
                    child: ListTile(
                      title: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              item["name"],
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.black,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              item["writer"],
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.black,
                                fontStyle: FontStyle.italic,
                              ),
                                 ),
                            Text(
                              "\$${item["price"].toStringAsFixed(2)}",
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                      trailing: IconButton(
                        icon: Icon(
                          inCart ? Icons.remove_shopping_cart : Icons.add_shopping_cart,
                          color: Colors.black,
                        ),
                        onPressed: () {
                          if (inCart) {
                            removeFromCart(item);
                          } else {
                            addToCart(item);
                          }
                        },
                          ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 16),
            Text(
              cartItems.isEmpty
                  ? "Cart Items: None"
                  : "Cart Items: ${cartItems.map((item) => item["name"]).join(', ')}",
              style: TextStyle(
                fontSize: 16,
                color: Colors.pink,
                fontWeight: FontWeight.w500,
              ),
            ),
              SizedBox(height: 8),
            Text(
              "Total Price: \$${totalPrice.toStringAsFixed(2)}",
              style: TextStyle(
                fontSize: 18,
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacementNamed(context, '/home');
              },
              child: Text("Back to Home"),
              style: ElevatedButton.styleFrom(backgroundColor: const Color.fromARGB(255, 237, 202, 213)),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/logout');
              },
              child: Text("Logout"),
              style: ElevatedButton.styleFrom(backgroundColor: const Color.fromARGB(255, 241, 195, 210)),
            ),
          ],
        ),
      ),
    );
  }
}
