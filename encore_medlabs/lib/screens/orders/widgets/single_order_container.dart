import 'package:auto_size_text/auto_size_text.dart';
import 'package:clipboard/clipboard.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:encore_medlabs/constants/colors.dart';
import 'package:encore_medlabs/utils/showSnackbar.dart';

import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';
import 'package:vs_scrollbar/vs_scrollbar.dart';
import 'package:intl/intl.dart';

class SingleContainer extends StatefulWidget {
  final String name;
  final String age;
  final String phone;
  final List tests;
  final String address;
  final String amount;
  final String status;
  final bool isMoneyCollected;
  final String docID;
  final Timestamp dateTime;
  const SingleContainer(
      {super.key,
      this.name = "Divyansh",
      this.age = "20",
      this.phone = "797979700",
      required this.tests,
      this.address = "Ravina Enclave ,Flat 202, BLock B , Bailey Road,",
      this.amount = "530",
      this.isMoneyCollected = false,
      required this.docID,
      this.status = "Processing",
      required this.dateTime});

  @override
  State<SingleContainer> createState() => _SingleContainerState();
}

class _SingleContainerState extends State<SingleContainer> {
  final _scrollController = ScrollController();

  void copyToClipboard(String phoneNumber, BuildContext context) {
    FlutterClipboard.copy(phoneNumber).then((value) {
      // Show a message or perform any action on successful copying
      showSnackBar(context, "Copied to Clipboard");
    });
  }

  //To update status
  Future<void> updateStatus(BuildContext context, int status) async {
    final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;
    try {
      if (status == 2) {
        await _firebaseFirestore
            .collection('orders')
            .doc(widget.docID)
            .update({'status': status, 'isAmountPaid': true});
      } else {
        await _firebaseFirestore
            .collection('orders')
            .doc(widget.docID)
            .update({'status': status});
      }

      showSnackBar(context, "Order Cancelled");
    } catch (e) {
      showSnackBar(context, "Something went wrong");
    }
  }

  @override
  Widget build(BuildContext context) {
    //Time formatting
    Timestamp timestamp = widget.dateTime;
    DateTime dateTime = timestamp.toDate();
    String formattedDate = DateFormat("dd/MM/yy").format(dateTime);
    String formattedTime = DateFormat("hh:mm:ss a").format(dateTime);
    String formattedDateTime = "$formattedDate $formattedTime";

    final size = MediaQuery.of(context).size;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Container(
        padding: const EdgeInsets.all(8),
        width: double.infinity,
        height: size.height * 0.38,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: AppColors.boxBackgroundColor,
        ),
        child: Stack(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: PopupMenuButton<String>(
                icon: const Icon(Icons.menu,
                    color: Colors.white), // Hamburger icon
                onSelected: (value) {
                  // Handle menu item selection

                  if (value == 'Cancel') {
                    updateStatus(context, 0);
                  }
                },
                itemBuilder: (BuildContext context) {
                  return [
                    'Cancel',
                  ].map((String choice) {
                    return PopupMenuItem<String>(
                      value: choice,
                      child: Text(choice),
                    );
                  }).toList();
                },
              ),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Name: ${widget.name}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                10.heightBox,
                Text(
                  'Age: ${widget.age}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                Row(
                  children: [
                    Text(
                      'Phone: ${widget.phone}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.content_copy,
                        color: Colors.white,
                        size: 18,
                      ),
                      onPressed: () {
                        copyToClipboard(widget.phone, context);
                      },
                    ),
                  ],
                ),
                const Text(
                  'Tests:',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                5.heightBox,
                Container(
                  height: size.height *
                      0.07, // Adjust the height based on your design
                  child: VsScrollbar(
                    controller: _scrollController,
                    isAlwaysShown: true,
                    showTrackOnHover: true,
                    child: ListView.builder(
                      controller: _scrollController,
                      itemCount: widget.tests.length,
                      itemBuilder: (context, index) {
                        return Text(
                          widget.tests[index],
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        );
                      },
                    ),
                  ),
                ),
                15.heightBox,
                AutoSizeText(
                  'Address: ${widget.address}',
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                10.heightBox,
                Text(
                  'Amount: RS.${widget.amount}',
                  style: const TextStyle(
                    color: Vx.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                10.heightBox,
                AutoSizeText(
                  'Status: ${widget.status}',
                  maxLines: 1,
                  style: const TextStyle(
                    color: Vx.red500,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                10.heightBox,
                AutoSizeText(
                  'Placed at: $formattedDateTime',
                  maxLines: 1,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
