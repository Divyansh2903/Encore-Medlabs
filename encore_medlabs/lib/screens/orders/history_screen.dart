import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:encore_medlabs/constants/colors.dart';
import 'package:encore_medlabs/screens/orders/widgets/single_order_container.dart';
import 'package:encore_medlabs/services/firebase_auth_services.dart';
import 'package:encore_medlabs/widgets/back_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  @override
  Widget build(BuildContext context) {
    final ap = Provider.of<AuthProvider>(context, listen: false);

    return Scaffold(
      backgroundColor: AppColors.homeBgColor,
      appBar: AppBar(
        toolbarHeight: ScreenUtil().setHeight(40),
        elevation: 0,
        backgroundColor: Colors.transparent,
        centerTitle: false,
        leading: const SizedBox(
            height: 20,
            child: XBackButton(
              isBgVisible: true,
            )),
        title: const Text(
          'Your orders',
          style: TextStyle(
            // fontWeight: FontWeight.bold,
            color: AppColors.textColorDark,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(top: 10, left: 20, right: 20),
          child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('orders')
                  .where('phone', isEqualTo: ap.userModel.phoneNumber)
                  .snapshots(),
              builder: (BuildContext context,
                  AsyncSnapshot<QuerySnapshot> snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }
                if (snapshot.hasData && snapshot.data!.docs.isEmpty) {
                  return Center(
                    child: Text(
                      "No orders!",
                      style: TextStyle(fontSize: 30),
                    ),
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
