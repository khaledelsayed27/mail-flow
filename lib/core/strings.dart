import 'package:flutter/material.dart';
import 'package:mail_flow/core/my_colors.dart';

class MyStrings {
  Widget buildSmallText(String text) {
    return Text(
      text,
      style: TextStyle(color: MyColors.myGrey, fontSize: 16),
      maxLines: 2,
      textAlign: TextAlign.center,
    );
  }

  Widget buildMediumlText(String text) {
    return Text(
      text,
      style: TextStyle(
        color: const Color.fromARGB(255, 30, 30, 30),
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
      maxLines: 2,
      textAlign: TextAlign.center,
    );
  }

  Widget buildLargeText(String text) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: MyColors.myBlack,
      ),
      maxLines: 2,
      textAlign: TextAlign.center,
    );
  }

  Widget buildProfileAppBarText(String text, {Color? color = Colors.white}) {
    return Text(
      text,
      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: color),
      maxLines: 2,
      textAlign: TextAlign.center,
    );
  }

  BoxShadow myBoxShadow() {
    return BoxShadow(
      color: const Color.fromARGB(35, 0, 0, 0),
      blurRadius: 10,
      spreadRadius: 2,
      offset: const Offset(0, 4),
    );
  }

  // bool isArabic() {
  //   return Intl.getCurrentLocale() == 'ar';
  // }

  SnackBar buildSnackBar(String successMesssage, Color backgroundColor) {
    return SnackBar(
      duration: Duration(seconds: 2),
      backgroundColor: backgroundColor,
      content: Text(
        successMesssage,
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        textAlign: TextAlign.center,
      ),
    );
  }
}

/////////////////////////////////////////////////////////

const String numberValidation = r'^[A-Za-z0-9]{4,10}$';
const String emailValidation =
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';

/////////////////////////////////////////////////////////
const String baseUrl = "https://api-mail.nexus-dxb.com/api/v1";
const String baseUrl1 = "https://";
const String baseUrl2 = ".api.nexusdxb-erp.com/api";
