import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    HomeScreen(),
    CartScreen(),
    NotificationsScreen(),
    ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: _screens[_selectedIndex],
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.green,
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_filled, color: Colors.white),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart_outlined, color: Colors.white),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.notifications_active, color: Colors.white),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person, color: Colors.white),
              label: '',
            ),
          ],
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white.withOpacity(0.6),
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
        ),
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  final List<Map<String, String>> vegetables = [
    {'name': 'Carrot', 'price': 'Rs. 60/kg', 'image': 'assets/images/carrot.png'},
    {'name': 'Tomato', 'price': 'Rs. 30/kg', 'image': 'assets/images/tomato.png'},
    {'name': 'Potato', 'price': 'Rs. 25/kg', 'image': 'assets/images/potato.png'},
    {'name': 'Onion', 'price': 'Rs. 40/kg', 'image': 'assets/images/onion.png'},
    {'name': 'Spinach', 'price': 'Rs. 20/kg', 'image': 'assets/images/spinach.png'},
    {'name': 'Broccoli', 'price': 'Rs. 50/kg', 'image': 'assets/images/broccoli.png'},
    {'name': 'Peas', 'price': 'Rs. 50/kg', 'image': 'assets/images/peas.png'},
    {'name': 'Cabbage', 'price': 'Rs. 35/kg', 'image': 'assets/images/cabbage.png'},
    {'name': 'Capsicum', 'price': 'Rs. 80/kg', 'image': 'assets/images/capsicum.png'},
    {'name': 'Cauliflower', 'price': 'Rs. 45/kg', 'image': 'assets/images/cauliflower.png'},
    {'name': 'Beetroot', 'price': 'Rs. 55/kg', 'image': 'assets/images/beetroot.png'},
    {'name': 'Mushroom', 'price': 'Rs. 120/kg', 'image': 'assets/images/mushroom.png'},
  ];

  final List<Map<String, String>> fruits = [
    {'name': 'Apple', 'price': 'Rs. 120/kg', 'image': 'assets/images/apple.png'},
    {'name': 'Banana', 'price': 'Rs. 40/dozen', 'image': 'assets/images/banana.png'},
    {'name': 'Grapes', 'price': 'Rs. 80/kg', 'image': 'assets/images/grapes.png'},
    {'name': 'Orange', 'price': 'Rs. 60/kg', 'image': 'assets/images/orange.png'},
    {'name': 'Strawberry', 'price': 'Rs. 150/kg', 'image': 'assets/images/strawberry.png'},
    {'name': 'Mango', 'price': 'Rs. 100/kg', 'image': 'assets/images/mango.png'},
    {'name': 'Pineapple', 'price': 'Rs. 90/kg', 'image': 'assets/images/pineapple.png'},
    {'name': 'Watermelon', 'price': 'Rs. 30/kg', 'image': 'assets/images/watermelon.png'},
    {'name': 'Papaya', 'price': 'Rs. 50/kg', 'image': 'assets/images/papaya.png'},
    {'name': 'Kiwi', 'price': 'Rs. 200/kg', 'image': 'assets/images/kiwi.png'},
    {'name': 'Pomegranate', 'price': 'Rs. 150/kg', 'image': 'assets/images/pomegranate.png'},
    {'name': 'Avocado', 'price': 'Rs. 250/kg', 'image': 'assets/images/avocado.png'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => SearchScreen()),
            );
          },
          child: Container(
            color: Colors.lightGreen[100],
            padding: EdgeInsets.all(8.0),
            child: Row(
              children: [
                Icon(Icons.search, color: Colors.green[900]),
                SizedBox(width: 10),
                Text(
                  'Search',
                  style: TextStyle(color: Colors.green[900], fontSize: 18),
                ),
              ],
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Stack(
                children: [
                  Image.asset('assets/images/offer_banner.png'), // Replace with your offer image
                  Positioned(
                    bottom: 20,
                    left: 20,
                    child: Text(
                      '50% OFF on First Order',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'Vegetables',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Container(
              height: 150,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: vegetables.length,
                itemBuilder: (context, index) {
                  return Container(
                    width: 120,
                    margin: EdgeInsets.all(8.0),
                    color: Colors.white,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          vegetables[index]['image']!,
                          height: 80,
                          width: 80,
                        ),
                        SizedBox(height: 8),
                        Text(
                          vegetables[index]['name']!,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          vegetables[index]['price']!,
                          style: TextStyle(
                            color: Colors.black54,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'Fruits',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Container(
              height: 150,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: fruits.length,
                itemBuilder: (context, index) {
                  return Container(
                    width: 120,
                    margin: EdgeInsets.all(8.0),
                    color: Colors.white,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          fruits[index]['image']!,
                          height: 80,
                          width: 80,
                        ),
                        SizedBox(height: 8),
                        Text(
                          fruits[index]['name']!,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          fruits[index]['price']!,
                          style: TextStyle(
                            color: Colors.black54,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CartScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Cart'),
        backgroundColor: Colors.green,
      ),
      body: Center(
        child: Text(
          'Cart Screen',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}

class NotificationsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Notifications'),
        backgroundColor: Colors.green,
      ),
      body: Center(
        child: Text(
          'Notifications Screen',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Profile'),
        backgroundColor: Colors.green,
      ),
      body: Center(
        child: Text(
          'Profile Screen',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}

class SearchScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Search'),
        backgroundColor: Colors.green,
      ),
      body: Center(
        child: Text(
          'Search Screen',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}