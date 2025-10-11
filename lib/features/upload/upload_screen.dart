// ignore_for_file: unused_local_variable
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:myapp6/core/components/custom_button.dart';
import 'package:image_picker/image_picker.dart';
import 'package:myapp6/core/functions/navigations.dart';
import 'package:myapp6/core/utils/TextStyle.dart';
import 'package:myapp6/core/utils/colors.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:myapp6/features/home/home_screen.dart';

class UploadScreen extends StatefulWidget {
  const UploadScreen({super.key});

  @override
  State<UploadScreen> createState() => _UploadScreenState();
}

class _UploadScreenState extends State<UploadScreen> {
  var NameController = TextEditingController();
  var formKey = GlobalKey<FormState>();
  String? path;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          TextButton(
            onPressed: () async {
              if (formKey.currentState!.validate() && path != null) {
                var Box = await Hive.openBox("user");
                var userBox = Hive.box("user");
                userBox.put("name", NameController.text);
                userBox.put("image", path);
                PushWithReplacment(context, HomeScreen());
              } else if (path == null) {
                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      title: Center(
                        child: Text(
                          "Error",
                          style: getSmallTextStyle(
                            20,
                            AppColor.primaryColor,
                            FontWeight.w600,
                          ),
                        ),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text("OK"),
                        ),
                      ],
                    );
                  },
                );
              }
            },
            child: Text(
              "Done",
              style: getSmallTextStyle(
                15,
                AppColor.primaryColor,
                FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 70,
                backgroundImage: path != null
                    ? FileImage(File(path!))
                    : NetworkImage("https://picsum.photos/200"),
              ),
              SizedBox(height: 30),
              CustomButton(
                text: "Upload From Camera",
                onpressed: () async {
                  await ImagePicker()
                      .pickImage(source: ImageSource.camera)
                      .then((Value) {
                        if (Value != null) {
                          setState(() {
                            path = Value.path;
                          });
                        }
                      });
                },
              ),
              SizedBox(height: 10),
              CustomButton(
                text: "Upload From Gallery",
                onpressed: () async {
                  await ImagePicker()
                      .pickImage(source: ImageSource.gallery)
                      .then((Value) {
                        if (Value != null) {
                          setState(() {
                            path = Value.path;
                          });
                        }
                      });
                },
              ),
              SizedBox(height: 10),
              Divider(
                color: AppColor.primaryColor,
                indent: 20,
                endIndent: 20,
                thickness: 2,
              ),
              SizedBox(height: 10),
              Form(
                key: formKey,
                child: Column(
                  children: [
                    TextFormField(
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "name is required";
                        } else if (RegExp("^[A-Z][a-z](2,8)").hasMatch(value)) {
                          return "min is 3";
                        }
                        return null;
                      },
                      controller: NameController,
                      decoration: InputDecoration(
                        hintText: " Enter your Name... ",
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: AppColor.primaryColor),
                          borderRadius: BorderRadius.circular(10),
                        ),

                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: AppColor.primaryColor),
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
