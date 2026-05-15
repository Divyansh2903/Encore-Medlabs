import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseDiscountService {
  static Future<Map<String, dynamic>> fetchLatestDiscountInfo() async {
    try {
      QuerySnapshot<Map<String, dynamic>> querySnapshot = await FirebaseFirestore
          .instance
          .collection('banners')
          .orderBy('timestamp',
              descending:
                  true) // Assuming there's a 'timestamp' field in your documents
          .limit(1)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        DocumentSnapshot<Map<String, dynamic>> snapshot =
            querySnapshot.docs.first;
        return snapshot.data()!;
      } else {
        return {}; // Return an empty map if no documents are found
      }
    } catch (e) {
      print('Error fetching latest discount info: $e');
      return {}; // Return an empty map on error
    }
  }
}
