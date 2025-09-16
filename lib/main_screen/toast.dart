import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

showToast(String msg,Color backGroundColor){

 return Fluttertoast.showToast(
      msg:msg ,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.CENTER,
      timeInSecForIosWeb: 1,
      backgroundColor: backGroundColor,
      textColor: Colors.white,
      fontSize: 16.0
  );

}