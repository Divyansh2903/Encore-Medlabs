import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:encore_medlabs/constants/constants.dart';
import 'package:encore_medlabs/models/user_model.dart';
import 'package:encore_medlabs/screens/cart/models/order_model.dart';
import 'package:encore_medlabs/utils/showSnackbar.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider extends ChangeNotifier {
  bool _isSignedIn = false;
  bool get isSignedIn => _isSignedIn;
  bool _isOtpView = false;
  bool get isOtpView => _isOtpView;

  bool _isLoading = false;
  bool get isLoading => _isLoading;
  String verify = '';

  bool _isDemoUser = false;
  bool get isDemoUser => _isDemoUser;

  UserModel? _userModel;
  UserModel get userModel => _userModel!;

  String? _uid;
  String get uid => _uid!;
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;

  AuthProvider() {
    checkAuth();
  }

  Future<void> checkAuth() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    _isSignedIn = prefs.getBool("is_signedin") ?? false;
    print("prefs");
    print(prefs.getBool("is_signedin") ?? false);
    notifyListeners();
  }

  Future setSignIn() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setBool("is_signedin", true);
    _isSignedIn = true;
    notifyListeners();
  }

  void signInWithPhone(BuildContext context, String phoneNumber) async {
    _isLoading = true;
    notifyListeners();

    if (phoneNumber.trim() == "+91 ${Constants.demoPhoneNumber}") {
      _isDemoUser = true;
      verify = "demo-verification-id";
      _isOtpView = true;
      _isLoading = false;
      notifyListeners();
      return;
    }

    try {
      await FirebaseAuth.instance.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        verificationCompleted: (PhoneAuthCredential credential) async {
          await _firebaseAuth.signInWithCredential(credential);
        },
        verificationFailed: (FirebaseAuthException e) {
          throw Exception(e.message);
        },
        codeSent: (String verificationId, int? resendToken) {
          verify = verificationId;
          _isOtpView = true;
          _isLoading = false;
          notifyListeners();
        },
        timeout: const Duration(seconds: 0),
        codeAutoRetrievalTimeout: (String verificationId) {},
      );
    } on FirebaseAuthException catch (e) {
      // ignore: use_build_context_synchronously
      showSnackBar(context, e.message.toString());
    }
  }

  void verifyOtp(
      {required BuildContext context,
      required String verificationId,
      required String userOtp,
      required Function onSuccess}) async {
    //show loading and then notify listeners

    if (_isDemoUser) {
      if (userOtp != Constants.demoOtp) {
        showSnackBar(context, "Please enter the correct OTP");
        return;
      }
      _uid = "demo-uid-${Constants.demoPhoneNumber}";
      _userModel = UserModel(
        name: "Demo User",
        email: "demo@encoremedlabs.com",
        dob: "01/01/1995",
        gender: "Male",
        address: "Demo Address, Encore Medlabs",
        phoneNumber: Constants.demoPhoneNumber,
        createdAt: DateTime.now().millisecondsSinceEpoch.toString(),
        uid: _uid!,
      );
      onSuccess();
      return;
    }

    try {
      _isLoading = true;
      notifyListeners();
      PhoneAuthCredential phoneAuthCredential = PhoneAuthProvider.credential(
          verificationId: verificationId, smsCode: userOtp);
      User? user =
          (await _firebaseAuth.signInWithCredential(phoneAuthCredential)).user;
      if (user != null) {
        _uid = user.uid;
        onSuccess();
      }
      _isLoading = false;
      notifyListeners();
    } on FirebaseAuthException catch (e) {
      saveErrorToFirestore(e.message);
      _isLoading = true;
      notifyListeners();
      showSnackBar(context, "Please enter the correct OTP");
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> saveErrorToFirestore(String? error) async {
    try {
      // Initialize Firebase

      // Get the current timestamp
      Timestamp timestamp = Timestamp.now();

      // Create a map with data to be stored
      Map<String, dynamic> errorData = {
        'error': error,
        'timestamp': timestamp,
      };

      // Add the data to the 'errors' collection
      await FirebaseFirestore.instance.collection('errors').add(errorData);

      print('Error saved to Firestore successfully.');
    } catch (e) {
      print('Error saving to Firestore: $e');
    }
  }

  //Db operations
  Future<bool> checkExistingUser() async {
    if (_isDemoUser) return true;
    DocumentSnapshot snapshot =
        await _firebaseFirestore.collection("users").doc(_uid).get();
    if (snapshot.exists) {
      print("User exists");
      return true;
    } else {
      print("New User");
      return false;
    }
  }

  Future<void> addOrder(
      OrdersModel orders, BuildContext context, Function onSuccess) async {
    try {
      // Convert the OrdersModel object to a map
      Map<String, dynamic> orderData = orders.toMap();

      // Add the order to a Firestore collection, e.g., "orders"
      await _firebaseFirestore.collection('orders').add(orderData);

      showSnackBar(context, "Order placed Successfully");
      onSuccess();
    } catch (e) {
      showSnackBar(context, "Something went wrong");
    }
  }

  void saveUserDataToFirebase(
      {required BuildContext context,
      required UserModel userModel,
      required Function onSuccess}) async {
    //show loading
    try {
      _isLoading = true;
      notifyListeners();
      userModel.createdAt = DateTime.now().millisecondsSinceEpoch.toString();
      userModel.phoneNumber = _firebaseAuth.currentUser!.phoneNumber!;
      userModel.uid = _firebaseAuth.currentUser!.uid;
      _userModel = userModel;
      await _firebaseFirestore
          .collection("users")
          .doc(_uid)
          .set(userModel.tomap())
          .then((value) {
        onSuccess();
      });
      _isLoading = false;
      notifyListeners();
    } on FirebaseAuthException catch (e) {
      _isLoading = true;
      notifyListeners();
      showSnackBar(context, e.message.toString());
      _isLoading = false;
      notifyListeners();
    }
  }

  //get data from db
  Future getDataFromFirestore() async {
    if (_isDemoUser) return;
    await _firebaseFirestore
        .collection("users")
        .doc(_firebaseAuth.currentUser!.uid)
        .get()
        .then((DocumentSnapshot snapshot) {
      _userModel = UserModel(
          name: snapshot['name'],
          email: snapshot['email'],
          dob: snapshot['dob'],
          gender: snapshot['gender'],
          address: snapshot['address'],
          phoneNumber: snapshot['phoneNumber'],
          createdAt: snapshot['createdAt'],
          uid: snapshot['uid']);
      _uid = userModel.uid;
    });
  }

  //save locally
  Future saveUserDataToSp() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString("user_model", jsonEncode(userModel.tomap()));
  }

  //get from local
  Future getDataFromSp() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String data = prefs.getString("user_model") ?? '';
    _userModel = UserModel.fromMap(jsonDecode(data));
    _uid = _userModel!.uid;
    notifyListeners();
  }

  //signout
  Future userSignOut() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    if (!_isDemoUser) {
      await _firebaseAuth.signOut();
    }
    _isSignedIn = false;
    _isOtpView = false;
    _isDemoUser = false;
    notifyListeners();
    prefs.clear();
  }
}
