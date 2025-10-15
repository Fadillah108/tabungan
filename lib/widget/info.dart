import 'package:fluttertoast/fluttertoast.dart';

class Info {
  static void snackbar(String message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
    );

    // Get.rawSnackbar(
    //   messageText: Text(
    //     message,
    //     style: TextStyle(color: Colors.white),
    //   ),
    //   duration: Duration(milliseconds: 1000),
    // );
  }
}
