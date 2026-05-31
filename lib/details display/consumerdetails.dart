import 'package:farm_to_home/customer/CustHomePage.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CustomerDetailsPage extends StatelessWidget {
  final String documentId; // Pass the document ID to this page

  CustomerDetailsPage({required this.documentId});

  @override
  Widget build(BuildContext context) {
    CollectionReference customers =
        FirebaseFirestore.instance.collection('customers');

    return FutureBuilder<DocumentSnapshot>(
      future: customers.doc(documentId).get(),
      builder:
          (BuildContext context, AsyncSnapshot<DocumentSnapshot> snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          if (snapshot.hasData) {
            Map<String, dynamic> data =
                snapshot.data!.data() as Map<String, dynamic>;
            return Scaffold(
              appBar: AppBar(
                title: Text('Customer Details'),
                backgroundColor: Colors.green,
              ),
              body: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Customer Details',
                      style:
                          Theme.of(context).textTheme.headlineLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Colors.green,
                              ),
                    ),
                    SizedBox(height: 24.0),
                    _buildDetailRow('Name', data['name']),
                    SizedBox(height: 16.0),
                    _buildDetailRow('Phone', data['phone']),
                    Spacer(), // Pushes the button to the bottom
                    Center(
                      child: ElevatedButton(
                        onPressed: () {
                         Navigator.push(
                          context,
                        MaterialPageRoute(builder: (context) =>  HomeScreen()),
                         );
                        },
                        child: Text('Confirm'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          padding: EdgeInsets.symmetric(
                              vertical: 12.0, horizontal: 100.0),
                          textStyle: TextStyle(
                            fontSize: 16.0,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          } else {
            return Scaffold(
              appBar: AppBar(
                title: Text('Customer Details'),
                backgroundColor: Colors.green,
              ),
              body: Center(
                child: Text('No data available',
                    style: TextStyle(color: Colors.red)),
              ),
            );
          }
        }

        return Scaffold(
          appBar: AppBar(
            title: Text('Customer Details'),
            backgroundColor: Colors.green,
          ),
          body: Center(child: CircularProgressIndicator()),
        );
      },
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          '$label:',
          style: TextStyle(
            fontSize: 18.0,
            fontWeight: FontWeight.bold,
            color: Colors.green,
          ),
        ),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: TextStyle(
              fontSize: 18.0,
              color: Colors.black87,
            ),
          ),
        ),
      ],
    );
  }

  
  
}
