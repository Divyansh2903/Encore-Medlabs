import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:encore_vendor_2/constants.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class BannerUpdatePage extends StatefulWidget {
  @override
  _BannerUpdatePageState createState() => _BannerUpdatePageState();
}

class _BannerUpdatePageState extends State<BannerUpdatePage> {
  final TextEditingController _discountController = TextEditingController();
  final TextEditingController _eventController = TextEditingController();
  bool isLoading = false;
  File? _image;

  Future<void> _getImage() async {
    final imagePicker = ImagePicker();
    final pickedFile = await imagePicker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  Future<void> _uploadData() async {
    setState(() {
      isLoading = true;
    });
    if (_image == null ||
        _discountController.text.isEmpty ||
        _eventController.text.isEmpty) {
      // Handle validation or show an error message
      return;
    }

    try {
      // Upload image to Firebase Storage
      final storageRef =
          FirebaseStorage.instance.ref().child('banners/${DateTime.now()}.png');
      await storageRef.putFile(_image!);

      // Get the download URL of the uploaded image
      final imageUrl = await storageRef.getDownloadURL();

      // Save data in Firebase Firestore
      await FirebaseFirestore.instance.collection('banners').add({
        'image': imageUrl,
        'discount': int.parse(_discountController.text),
        'event': _eventController.text,
        'timestamp': FieldValue.serverTimestamp(),
      });

      // Clear the form after successful submission
      _discountController.clear();
      _eventController.clear();
      setState(() {
        _image = null;
      });
      setState(() {
        isLoading = false;
      });
      // Show success message or navigate to another screen
    } catch (error) {
      // Handle errors
      print('Error uploading data: $error');
      // Show an error message to the user
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: AppColors.boxBackgrowhundColor,
      appBar: AppBar(
        backgroundColor: AppColors.boxBackgroundColor,
        title: Text('Banner Update'),
      ),
      body: isLoading
          ? Center(
              child: CircularProgressIndicator(),
            )
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  GestureDetector(
                    onTap: _getImage,
                    child: _image == null
                        ? Container(
                            height: 150,
                            color: Colors.grey,
                            child: Center(
                              child: Icon(Icons.camera_alt,
                                  size: 50, color: Colors.white),
                            ),
                          )
                        : Image.file(_image!, height: 150, fit: BoxFit.cover),
                  ),
                  SizedBox(height: 16),
                  TextField(
                    controller: _discountController,
                    decoration: InputDecoration(
                      labelText: 'Discount %',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                  SizedBox(height: 16),
                  TextField(
                    controller: _eventController,
                    decoration: InputDecoration(
                      labelText: 'Event',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _uploadData,
                    child: Text('Submit'),
                  ),
                ],
              ),
            ),
    );
  }
}
