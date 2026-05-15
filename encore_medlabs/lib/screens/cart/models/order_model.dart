class OrdersModel {
  String name;
  String age;
  String phone;
  List<String> testNames;
  String location;
  String totalAmount;
  int status;
  bool isAmountPaid;
  DateTime orderDateTime;

  OrdersModel({
    required this.name,
    required this.age,
    required this.phone,
    required this.testNames,
    required this.location,
    required this.totalAmount,
    required this.status,
    required this.isAmountPaid,
    required this.orderDateTime,
  });

  // Create a factory constructor to convert from a Map to an OrdersModel object
  factory OrdersModel.fromMap(Map<String, dynamic> map) {
    return OrdersModel(
      name: map['name'],
      age: map['age'],
      phone: map['phone'],
      testNames: List<String>.from(map['testNames']),
      location: map['location'],
      totalAmount: map['totalAmount'],
      status: map['status'],
      isAmountPaid: map['isAmountPaid'],
      orderDateTime: map['orderDateTime'],
    );
  }

  // Create a method to convert the object to a Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'age': age,
      'phone': phone,
      'testNames': testNames,
      'location': location,
      'totalAmount': totalAmount,
      'status': status,
      'isAmountPaid': isAmountPaid,
      'orderDateTime': orderDateTime,
    };
  }
}
