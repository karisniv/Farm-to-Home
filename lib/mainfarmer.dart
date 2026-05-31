import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

void main() {
  runApp(MaterialApp(
    home: MainPage(),
    debugShowCheckedModeBanner: false,
  ));
}

class MainPage extends StatefulWidget {
  @override
  _MainPageState createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 3;

  static List<Widget> _widgetOptions = <Widget>[
    DeliveryPage(),
    FarmerToFarmerPage(), // Added FarmerToFarmerPage here
    NotificationPage(),
    FarmerProfilePage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _widgetOptions.elementAt(_selectedIndex),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.local_shipping_outlined),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.sync_alt),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_none),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: '',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.white,
        backgroundColor: Colors.green,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}

class FarmerProfilePage extends StatefulWidget {
  @override
  _FarmerProfilePageState createState() => _FarmerProfilePageState();
}

class _FarmerProfilePageState extends State<FarmerProfilePage> {
  bool _showStock = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Profile'),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundImage: AssetImage('assets/farmer.jpg'),
                ),
                SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Ramasamy',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text('Erode, chennimalai'),
                    Text(
                      'Born to live as a farmer',
                      style: TextStyle(
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    SizedBox(height: 8),
                    RatingBar.builder(
                      initialRating: 4,
                      minRating: 1,
                      direction: Axis.horizontal,
                      allowHalfRating: true,
                      itemCount: 5,
                      itemPadding: EdgeInsets.symmetric(horizontal: 4.0),
                      itemBuilder: (context, _) => Icon(
                        Icons.star,
                        color: Colors.amber,
                      ),
                      onRatingUpdate: (rating) {
                        // Handle rating update
                        print(rating);
                      },
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                buildButton('Edit profile'),
                buildButton('Share profile'),
              ],
            ),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _showStock = !_showStock;
                    });
                  },
                  child: buildButton('Stock'),
                ),
                GestureDetector(
                  onTap: () {
                    // Navigate to Price Analysis Page
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PriceAnalysisPage(),
                      ),
                    );
                  },
                  child: buildButton('Price Analysis'),
                ),
              ],
            ),
            SizedBox(height: 16),
            if (_showStock) ...[
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(16.0),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 1,
                  ),
                  itemCount: 6, // Replace with actual count of stock items
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        // Navigate to Stock Detail Page with product information
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => StockDetailPage(
                              productName: 'Tomato',
                              price: 35,
                              quantity: 100,
                              imagePath: 'assets/tomato.png',
                            ),
                          ),
                        );
                      },
                      child: Container(
                        color: Colors.grey.shade300,
                        child: Image.asset('assets/stock.jpeg'), // Stock image asset
                      ),
                    );
                  },
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget buildButton(String title) {
    return Container(
      width: 150,
      height: 50,
      decoration: BoxDecoration(
        color: Color(0xFFA8E6A2),
        borderRadius: BorderRadius.circular(8),
      ),
      alignment: Alignment.center,
      child: Text(
        title,
        style: TextStyle(
          color: Colors.black,
        ),
      ),
    );
  }
}

// StockDetailPage displaying stock details
class StockDetailPage extends StatelessWidget {
  final String productName;
  final double price;
  final int quantity;
  final String imagePath;

  StockDetailPage({
    required this.productName,
    required this.price,
    required this.quantity,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Stock Details'),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Image.asset(imagePath, height: 150, fit: BoxFit.cover), // Stock image
            SizedBox(height: 16),
            Text(
              'Product name: $productName',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              'Rs:${price.toStringAsFixed(2)}/kg',
              style: TextStyle(color: Colors.green, fontSize: 20),
            ),
            SizedBox(height: 8),
            Text(
              'Qty: $quantity kg',
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {
                // Add edit logic if necessary
              },
              icon: Icon(Icons.edit),
              label: Text('Edit data'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green, // Direct color application
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// PriceAnalysisPage displaying list of products
class PriceAnalysisPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Price Analysis'),
        backgroundColor: Colors.green,
      ),
      body: ListView.builder(
        itemCount: 5, // Replace with actual count of products
        itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage('assets/farmer.jpg'),
            ),
            title: Text('Tomato'),
            onTap: () {
              // Navigate to Price Detail Page
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => PriceDetailPage(),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

// PriceDetailPage displaying detailed price analysis for selected product
class PriceDetailPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Price Analysis'),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Image.asset('assets/tomato.png', height: 150, fit: BoxFit.cover), // Product image
            SizedBox(height: 16),
            Text(
              'Today Average price',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              'Rs:20/kg',
              style: TextStyle(color: Colors.green, fontSize: 20),
            ),
            SizedBox(height: 16),
            Image.asset('assets/price_graph.png', height: 150, fit: BoxFit.cover), // Graph image
          ],
        ),
      ),
    );
  }
}

// DeliveryPage displaying delivery details
class DeliveryPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Color(0xFF4CAF50), // Green color
        title: Text('Delivery', style: TextStyle(fontSize: 24)),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Upcoming Delivery',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),
            _buildDeliveryItem(
              imageAsset: 'assets/tomato.png', // Replace with your actual asset image path
              itemName: 'Tomato',
              userId: '1234568',
              isUpcoming: true,
            ),
            SizedBox(height: 16),
            _buildDeliveryItem(
              imageAsset: 'assets/tomato.png', // Replace with your actual asset image path
              itemName: 'Tomato',
              userId: '1234568',
              isUpcoming: true,
            ),
            SizedBox(height: 32),
            Text(
              'Recent Delivery',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),
            _buildDeliveryItem(
              imageAsset: 'assets/apple.png', // Replace with your actual asset image path
              itemName: 'Apple',
              userId: '1234568',
              isUpcoming: false,
              status: 'Progress',
              statusColor: Colors.yellow,
            ),
            SizedBox(height: 8),
            _buildDeliveryItem(
              imageAsset: 'assets/apple.png', // Replace with your actual asset image path
              itemName: 'Apple',
              userId: '1234568',
              isUpcoming: false,
              status: 'Progress',
              statusColor: Colors.yellow,
            ),
            SizedBox(height: 8),
            _buildDeliveryItem(
              imageAsset: 'assets/apple.png', // Replace with your actual asset image path
              itemName: 'Apple',
              userId: '1234568',
              isUpcoming: false,
              status: 'Delivered',
              statusColor: Colors.green,
            ),
            SizedBox(height: 8),
            _buildDeliveryItem(
              imageAsset: 'assets/apple.png', // Replace with your actual asset image path
              itemName: 'Apple',
              userId: '1234568',
              isUpcoming: false,
              status: 'Delivered',
              statusColor: Colors.green,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDeliveryItem({
    required String imageAsset,
    required String itemName,
    required String userId,
    required bool isUpcoming,
    String? status,
    Color? statusColor,
  }) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundImage: AssetImage(imageAsset),
          ),
          SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                itemName,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'userid:$userId',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black54,
                ),
              ),
            ],
          ),
          Spacer(),
          if (isUpcoming)
            Row(
              children: [
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.close, color: Colors.red, size: 32),
                ),
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.check, color: Colors.green, size: 32),
                ),
              ],
            )
          else
            Container(
              padding: EdgeInsets.symmetric(vertical: 6, horizontal: 12),
              decoration: BoxDecoration(
                color: statusColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                status!,
                style: TextStyle(color: Colors.white, fontSize: 14),
              ),
            ),
        ],
      ),
    );
  }
}

// FarmerToFarmerPage displaying content for farmer-to-farmer interactions
class FarmerToFarmerPage extends StatefulWidget {
  @override
  _FarmerToFarmerPageState createState() => _FarmerToFarmerPageState();
}

class _FarmerToFarmerPageState extends State<FarmerToFarmerPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Farmer To Farmer'),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 16),
            Text(
              'Products',
              style: TextStyle(
                color: Colors.green,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  ProductCircle(imageUrl: 'assets/product1.png'),
                  SizedBox(width: 8),
                  ProductCircle(imageUrl: 'assets/product2.png'),
                  SizedBox(width: 8),
                  ProductCircle(imageUrl: 'assets/product3.png'),
                  SizedBox(width: 8),
                  ProductCircle(imageUrl: 'assets/product4.png'),
                  // Add more ProductCircle widgets as needed
                ],
              ),
            ),
            SizedBox(height: 16),
            Text(
              'Farmers',
              style: TextStyle(
                color: Colors.green,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Expanded(
              child: ListView(
                children: [
                  FarmerTile(name: 'Ramasamy', crop: 'Tomato'),
                  FarmerTile(name: 'Kuppusamy', crop: 'Tomato'),
                  FarmerTile(name: 'Kanthsamy', crop: 'Tomato'),
                  FarmerTile(name: 'Kumarasamy', crop: 'Tomato'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProductCircle extends StatelessWidget {
  final String imageUrl;

  ProductCircle({required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 30,
      backgroundImage: AssetImage(imageUrl),
      backgroundColor: Colors.green,
    );
  }
}

class FarmerTile extends StatelessWidget {
  final String name;
  final String crop;

  FarmerTile({required this.name, required this.crop});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        radius: 30,
        backgroundImage: NetworkImage(
            'https://via.placeholder.com/150'), // Replace with actual image URL
      ),
      title: Text(name, style: TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(crop),
    );
  }
}

class NotificationPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Notification'),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Upcoming Delivery',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            DeliveryCard(
              imageUrl: 'assets/tomato.png',
              title: 'Tomato',
              userId: '1234568',
              isAccepted: false,
            ),
            SizedBox(height: 10),
            DeliveryCard(
              imageUrl: 'assets/tomato.png',
              title: 'Tomato',
              userId: '1234568',
              isAccepted: false,
            ),
            SizedBox(height: 20),
            Text(
              'Accepted Delivery',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            AcceptedDeliveryCard(
              imageUrl: 'assets/tomato.png',
              title: 'Tomato',
              userId: '1234568',
              orders: 'Tomato : 1kg',
              pickupTime: '15 min',
            ),
          ],
        ),
      ),
    );
  }
}

class DeliveryCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String userId;
  final bool isAccepted;

  DeliveryCard({
    required this.imageUrl,
    required this.title,
    required this.userId,
    required this.isAccepted,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundImage: AssetImage(imageUrl),
          ),
          SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              Text('userid:$userId'),
            ],
          ),
          Spacer(),
          IconButton(
            icon: Icon(Icons.cancel, color: Colors.red),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(Icons.check_circle, color: Colors.green),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}

class AcceptedDeliveryCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String userId;
  final String orders;
  final String pickupTime;

  AcceptedDeliveryCard({
    required this.imageUrl,
    required this.title,
    required this.userId,
    required this.orders,
    required this.pickupTime,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 30,
                backgroundImage: AssetImage(imageUrl),
              ),
              SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  Text('userid:$userId'),
                ],
              ),
            ],
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Orders :',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(orders),
              Text(
                'Picking up in :',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(pickupTime),
            ],
          ),
        ],
      ),
    );
  }
}
