import 'dart:io';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:myapp6/core/components/custom_button.dart';
import 'package:myapp6/core/components/header.dart';
import 'package:date_picker_timeline/date_picker_timeline.dart';
import 'package:myapp6/core/utils/colors.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var userBox = Hive.box('user');
     String name = userBox.get("name");
    String path = userBox.get("image");
  
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
             
              header(title :'Hello ,$name', text:"Have a Nice Day !",customWidget: CircleAvatar(radius: 70, backgroundImage: FileImage(File(path))),),
              SizedBox(height: 20,),
              
              header( title:DateFormat("MMM dd, yyyy").format(DateTime.now()),text:"Today",customWidget:CustomButton(text: "+ Add Task", onpressed: (){},
              width: 130,
              
              ) ,
              ),
                SizedBox(height: 20,),
               DatePicker(
        DateTime.now(),
        height: 100,
        width: 80,
        initialSelectedDate: DateTime.now(),
        selectionColor: AppColor.primaryColor,
        selectedTextColor: Colors.white,
        onDateChange: (date) {
          // New date selected
         // setState(() {
           // _selectedValue = date;
          //}
         // );
        },
      ),
            ],
          ),
        ),
      ),
    );
  }
}
