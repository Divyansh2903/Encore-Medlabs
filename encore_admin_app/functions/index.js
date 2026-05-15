const functions = require("firebase-functions");
const admin = require("firebase-admin");
admin.initializeApp();

exports.sendOrderNotification = functions.firestore
  .document("orders/{orderId}")
  .onCreate((snap, context) => {
    const newOrder = snap.data();
    const message = {
      notification: {
        title: "New Order",
        body: "A new order has been placed.",
      },
      topic: "vendor_orders",
    };
    return admin.messaging().send(message);
  });
