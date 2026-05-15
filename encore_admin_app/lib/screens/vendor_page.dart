import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:encore_vendor_2/constants.dart';
import 'package:encore_vendor_2/screens/banner_page.dart';
import 'package:encore_vendor_2/widgets/single_view_container.dart';
import 'package:flutter/material.dart';

class MyScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MyDrawer(),
      appBar: AppBar(
        backgroundColor: AppColors.primaryLighter,
        title: Text('Encore Dashboard'), // Title text centered
        centerTitle: true, // Center the title
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(top: 10, left: 20, right: 20),
          child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('orders')
                  .orderBy('orderDateTime', descending: true)
                  .snapshots(),
              builder: (BuildContext context,
                  AsyncSnapshot<QuerySnapshot> snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }
                final data = snapshot.data?.docs;
                return ListView.builder(
                    itemCount: data!.length,
                    itemBuilder: (context, index) {
                      String status = '';
                      if (data[index]['status'] == 1) {
                        status = "Processing";
                      } else if (data[index]['status'] == 2) {
                        status = "Sample Collected and Amount Paid";
                      } else if (data[index]['status'] == 3) {
                        status = "Report given";
                      } else if (data[index]['status'] == 4) {
                        status = "Completed";
                      } else if (data[index]['status'] == 0) {
                        status = "Canceled";
                      }
                      return SingleContainer(
                        docID: data[index].id,
                        name: data[index]['name'],
                        age: data[index]['age'],
                        address: data[index]['location'],
                        phone: data[index]['phone'],
                        status: status,
                        isMoneyCollected: data[index]['isAmountPaid'],
                        tests: data[index]['testNames'],
                        amount: data[index]['totalAmount'],
                        dateTime: data[index]['orderDateTime'],
                      );
                    });
              }),
        ),
      ),
    );
  }
}

class MyDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          DrawerHeader(
            decoration: BoxDecoration(
              color: AppColors.primaryDark,
            ),
            child: Text(
              'Encore Vendor App',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
              ),
            ),
          ),
          ListTile(
            title: Text(
              'Banner Update',
              style: TextStyle(
                color: Colors.black,
                fontSize: 20,
              ),
            ),
            onTap: () {
              Navigator.pop(context); // Close the drawer
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => BannerUpdatePage()),
              );
            },
          ),
          // Add more ListTiles for other options if needed
        ],
      ),
    );
  }
}
