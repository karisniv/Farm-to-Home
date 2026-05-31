import 'package:farm_to_home/mainfarmer.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';


class FarmerDetailsPage extends StatelessWidget {
  final String documentId; // Pass the document ID to this page

  FarmerDetailsPage({required this.documentId});

  @override
  Widget build(BuildContext context) {
    CollectionReference farmers =
        FirebaseFirestore.instance.collection('farmers');

    return FutureBuilder<DocumentSnapshot>(
      future: farmers.doc(documentId).get(),
      builder:
          (BuildContext context, AsyncSnapshot<DocumentSnapshot> snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          if (snapshot.hasData) {
            Map<String, dynamic> data =
                snapshot.data!.data() as Map<String, dynamic>;
            return Scaffold(
              appBar: AppBar(
                title: Text('Farmer Details'),
                backgroundColor: Colors.green, // Changed to green
              ),
              body: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildDetailRow('Membership ID', data['membershipId']),
                    SizedBox(height: 16.0),
                    _buildDetailRow('Name', data['name']),
                    SizedBox(height: 16.0),
                    _buildDetailRow('Place', data['place']),
                    SizedBox(height: 16.0),
                    _buildDetailRow('Phone', data['phone']),
                    SizedBox(height: 16.0),
                    _buildDetailRow('Aadhar', data['aadhar']),
                    Spacer(), // Pushes the button to the bottom
                    Center(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                          context,
                        MaterialPageRoute(builder: (context) =>  MainPage()),
                         );
                        },
                        child: Text('Confirm'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green, // Button color
                          padding: EdgeInsets.symmetric(
                              vertical: 12.0, horizontal: 24.0),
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
                title: Text('Farmer Details'),
                backgroundColor: Colors.green, // Changed to green
              ),
              body: Center(
                child: Text(
                  'No data available',
                  style: TextStyle(color: Colors.red),
                ),
              ),
            );
          }
        }

        return Scaffold(
          appBar: AppBar(
            title: Text('Farmer Details'),
            backgroundColor: Colors.green, // Changed to green
          ),
          body: Center(child: CircularProgressIndicator()),
        );
      },
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Expanded(
          child: Text(
            '$label:',
            style: TextStyle(
              fontSize: 16.0,
              fontWeight: FontWeight.bold,
              color: Colors.green, // Changed to green
            ),
          ),
        ),
        Expanded(
          flex: 2,
          child: Text(
            value,
            style: TextStyle(
              fontSize: 16.0,
              color: Colors.black87,
            ),
          ),
        ),
      ],
    );
  }

  void _showConfirmationDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Confirmation'),
          content: Text('Farmer details have been confirmed.'),
          actions: [
            TextButton(
              child: Text('OK'),
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
            ),
          ],
        );
      },
    );
  }
}
