import 'dart:math';

import 'package:flutter/material.dart';
import 'package:quickalert/models/quickalert_type.dart';
import 'package:quickalert/widgets/quickalert_dialog.dart';

import '../PDFreader/quotation.dart';

// ignore: must_be_immutable
class CustomButtonEmpty extends StatelessWidget {
  String courseName;
  IconData icon;
  String years;
  var random = Random();
  quotations _quotaion = new quotations();
  CustomButtonEmpty(this.courseName, this.icon, this.years);

  // ignore: unused_element
  void _showAlert(BuildContext context) {
    String writedQutaiton =
        _quotaion.getQutation(random.nextInt(_quotaion.getLenght()));
    QuickAlert.show(
        //customAsset: 'assets/images/error_message.png',
        context: context,
        type: QuickAlertType.info,
        //titleColor: Color.fromARGB(255, 0, 110, 4),
        title: 'حكمة اليوم',
        textColor: Color.fromARGB(255, 7, 102, 35),
        text: writedQutaiton,
        confirmBtnText: 'OK',
        backgroundColor: Colors.white60,
        confirmBtnColor: Color.fromARGB(255, 7, 102, 35));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        margin: EdgeInsets.all(8),
        width: 130,
        height: 45,
        // ignore: deprecated_member_use
        child: ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            foregroundColor: const Color(0xFF63d471),
            backgroundColor: Colors.green[900],
          ),
          label: Text(
            courseName,
            style: TextStyle(
                color: Colors.white,
                fontFamily: 'Kufi',
                fontSize: 10,
                fontWeight: FontWeight.bold),
          ),
          icon: Icon(
            icon,
            color: Colors.white,
          ),
          onPressed: () {
            _showAlert(context);
          },
        ));
  }
}
