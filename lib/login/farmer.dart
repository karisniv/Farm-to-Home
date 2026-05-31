import 'package:farm_to_home/details%20display/farmerdetails.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FarmerPage extends StatefulWidget {
  @override
  _FarmerPageState createState() => _FarmerPageState();
}

class _FarmerPageState extends State<FarmerPage> {
  final TextEditingController _membershipIdController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _placeController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _aadharController = TextEditingController();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> _submitFarmer() async {
    String enteredId = _membershipIdController.text.trim();

    try {
      // Check if the membershipId exists in the allowed_members collection
      QuerySnapshot querySnapshot = await _firestore
          .collection('allowed_members')
          .where('membershipId', isEqualTo: enteredId)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        // Membership ID is valid, proceed to save the farmer's data
        DocumentReference docRef = await _firestore.collection('farmers').add({
          'membershipId': _membershipIdController.text.trim(),
          'name': _nameController.text.trim(),
          'place': _placeController.text.trim(),
          'phone': _phoneController.text.trim(),
          'aadhar': _aadharController.text.trim(),
          'createdAt': FieldValue.serverTimestamp(),
        });
        print('Farmer data saved');

        // Navigate to FarmerDetailsPage with the document ID
        Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => FarmerDetailsPage(documentId: docRef.id)),
        );
      } else {
        // Membership ID is not valid, show error
        _showErrorDialog('Invalid Membership ID. Access Denied.');
      }
    } catch (e) {
      print('Error: $e');
      _showErrorDialog('An error occurred while trying to authenticate.');
    }
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Error'),
          content: Text(message),
          actions: [
            TextButton(
              child: Text('OK'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Farmer Details'),
        backgroundColor: Colors.teal,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildTextField(
              controller: _membershipIdController,
              label: 'Membership ID',
              keyboardType: TextInputType.text,
            ),
            SizedBox(height: 16.0),
            _buildTextField(
              controller: _nameController,
              label: 'Name',
              keyboardType: TextInputType.text,
            ),
            SizedBox(height: 16.0),
            _buildTextField(
              controller: _placeController,
              label: 'Place',
              keyboardType: TextInputType.text,
            ),
            SizedBox(height: 16.0),
            _buildTextField(
              controller: _phoneController,
              label: 'Phone Number',
              keyboardType: TextInputType.phone,
            ),
            SizedBox(height: 16.0),
            _buildTextField(
              controller: _aadharController,
              label: 'Aadhar Number',
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 24.0),
            ElevatedButton(
              onPressed: _submitFarmer,
              child: Text('Submit'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required TextInputType keyboardType,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(),
        contentPadding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
      ),
    );
  }
}
