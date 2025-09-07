import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_storage/firebase_storage.dart' as fStorage;

import '../consts/validator.dart';
import '../global/global.dart';
import '../splashScreen/splash_screen.dart';
import '../widgets/app_name_text.dart';
import '../widgets/image_picker_widget.dart';
import '../widgets/loading_dialog.dart';
import '../widgets/subtitle_text.dart';
import '../widgets/title_text.dart';

class RegisterScreen extends StatefulWidget {
  static const routeName = "/RegisterScreen";

  const RegisterScreen({Key? key}) : super(key: key);

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  bool obscureText = true;

  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  late final TextEditingController _repeatPasswordController;
  late final TextEditingController _phoneNumberController;
  late final TextEditingController _locationController;


  late final FocusNode _nameFocusNode;
  late final FocusNode _emailFocusNode;
  late final FocusNode _passwordFocusNode;
  late final FocusNode _repeatPasswordFocusNode;
  late final FocusNode _phoneNumberFocusNode;
  late final FocusNode _locationFocusNode;

  final _formKey = GlobalKey<FormState>();

  XFile? _pickedImage;

  String downloadUrlImage = "";

  static Future<void> imagePickerDialog({
    required BuildContext context,
    required Function cameraFCT,
    required Function galleryFCT,
    required Function removeFCT,
  }) async {
    await showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.0)),
            title: const Center(
              child: TitleTextWidget(
                label: "Choose option",
              ),
            ),
            content: SingleChildScrollView(
              child: ListBody(
                children: [
                  TextButton.icon(
                    onPressed: () {
                      cameraFCT();
                      if (Navigator.canPop(context)) {
                        Navigator.pop(context);
                      }
                    },
                    icon: const Icon(
                      Icons.camera,
                      color: Colors.black,
                    ),
                    label: const Text(
                      "Camera",
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {
                      galleryFCT();
                      if (Navigator.canPop(context)) {
                        Navigator.pop(context);
                      }
                    },
                    icon: const Icon(Icons.browse_gallery, color: Colors.black),
                    label: const Text(
                      "Gallery",
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {
                      removeFCT();
                      if (Navigator.canPop(context)) {
                        Navigator.pop(context);
                      }
                    },
                    icon: const Icon(Icons.remove_circle_outline,
                        color: Colors.red),
                    label: const Text(
                      "Remove",
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                ],
              ),
            ),
          );
        });
  }

  @override
  void initState() {
    // TODO: implement initState
    _nameController = TextEditingController();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _repeatPasswordController = TextEditingController();
    _phoneNumberController = TextEditingController();
    _locationController = TextEditingController();
    _nameFocusNode = FocusNode();
    _emailFocusNode = FocusNode();
    _passwordFocusNode = FocusNode();
    _repeatPasswordFocusNode = FocusNode();
    _phoneNumberFocusNode = FocusNode();
    _locationFocusNode = FocusNode();
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    if (mounted) {
      _emailController.dispose();
      _nameController.dispose();
      _passwordController.dispose();
      _repeatPasswordController.dispose();
      _phoneNumberController.dispose();
      _locationController.dispose();
      _emailFocusNode.dispose();
      _nameFocusNode.dispose();
      _passwordFocusNode.dispose();
      _repeatPasswordFocusNode.dispose();
      _phoneNumberFocusNode.dispose();
      _locationFocusNode.dispose();
    }
    super.dispose();
  }

  Future<void> _registerFCT() async {
    final isValid = _formKey.currentState?.validate();
    FocusScope.of(context).unfocus();

    showDialog(
        context: context,
        builder: (c){
          return LoadingDialogWidget(
            message: "Registering your account. ",
          );
        });

    //upload image to storage
    String fileName = DateTime.now().millisecondsSinceEpoch.toString();
    fStorage.Reference storageRef = fStorage.FirebaseStorage.instance
        .ref()
        .child("sellersImages")
        .child(fileName);
    fStorage.UploadTask uploadImageTask =
    storageRef.putFile(File(_pickedImage!.path));
    fStorage.TaskSnapshot taskSnapshot =
    await uploadImageTask.whenComplete(() {});
    await taskSnapshot.ref.getDownloadURL().then((urlImage) {
      downloadUrlImage = urlImage;
    });

    //save the user info to firebase datastore
    saveInformationToDatabase();
  }

  Future<void> localImagePicker() async {
    final ImagePicker imagePicker = ImagePicker();
    await imagePickerDialog(
        context: context,
        cameraFCT: () async {
          _pickedImage =
              await imagePicker.pickImage(source: ImageSource.camera);
          setState(() {});
        },
        galleryFCT: () async {
          _pickedImage =
              await imagePicker.pickImage(source: ImageSource.gallery);
          setState(() {});
        },
        removeFCT: () {
          setState(() {
            _pickedImage = null;
          });
        });
  }

  saveInformationToDatabase() async {
    //authenticate the user
    User? currentUser;
    await FirebaseAuth.instance
        .createUserWithEmailAndPassword(
            email: _emailController.text.trim(),
            password: _passwordController.text.trim())
        .then((auth) {
      currentUser = auth.user;
    }).catchError((errorMessage) {
      Navigator.pop(context);
      Fluttertoast.showToast(msg: "Error Occurred: \n $errorMessage");
    });

    if (currentUser != null) {
      //save info to database
      saveInformationToFirestoreAndLocally(currentUser!);
    }
  }

  saveInformationToFirestoreAndLocally(User currentUser) async{
    //save to firestore
    FirebaseFirestore.instance.collection("sellers").doc(currentUser.uid).set({
      "uid": currentUser.uid,
      "email": currentUser.email,
      "name": _nameController.text.trim(),
      "photoUrl": downloadUrlImage,
      "phone": _phoneNumberController.text.trim(),
      "address": _locationController.text.trim(),
      "status": "approved",
      "earnings": 0.0
    });

    //save locally
    sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences!.setString("uid", currentUser.uid);
    await sharedPreferences!.setString("email", currentUser.email!);
    await sharedPreferences!.setString("name", _nameController.text.trim());
    await sharedPreferences!.setString("photoUrl", downloadUrlImage);

    if(mounted){
      Navigator.push(context, MaterialPageRoute(builder: (c) => const SplashScreen()));
    }
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
          body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                height: 60,
              ),
              AppNameTextWidget(),
              SizedBox(
                height: 30,
              ),
              // Padding(
              //   padding: EdgeInsets.all(8.0),
              //   child: Align(
              //     child: Column(
              //       crossAxisAlignment: CrossAxisAlignment.start,
              //       children: [
              //         TitleTextWidget(label: "Welcome User!"),
              //         SubtitleTextWidget(label: "Join Our Community, Register Today, and Start Shopping Hassle-Free!")
              //       ],
              //     ),
              //     alignment: Alignment.centerLeft,
              //   ),
              // ),
              const Padding(
                padding: EdgeInsets.all(8.0),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: TitleTextWidget(label: "Welcome User!"),
                ),
              ),
              const Padding(
                padding: EdgeInsets.all(8.0),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: SubtitleTextWidget(
                      fontSize: 15,
                      label:
                          "Join Our Community, Register Today, and Start Shopping Hassle-Free!"),
                ),
              ),
              const SizedBox(
                height: 22,
              ),
              SizedBox(
                  height: size.width * 0.3,
                  width: size.width * 0.3,
                  child: PickImageWidget(
                    function: () async {
                      await localImagePicker();
                    },
                    pickedImage: _pickedImage,
                  )),
              const SizedBox(
                height: 22,
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        TextFormField(
                          controller: _nameController,
                          focusNode: _nameFocusNode,
                          textInputAction: TextInputAction.next,
                          keyboardType: TextInputType.name,
                          decoration: const InputDecoration(
                              hintText: "Full Name",
                              prefixIcon: Icon(Icons.person)),
                          onFieldSubmitted: (value) {
                            FocusScope.of(context)
                                .requestFocus(_emailFocusNode);
                          },
                          validator: (value) {
                            return MyValidators.displayNameValidator(value);
                          },
                        ),
                        const SizedBox(
                          height: 16.0,
                        ),
                        TextFormField(
                          controller: _emailController,
                          focusNode: _emailFocusNode,
                          textInputAction: TextInputAction.next,
                          keyboardType: TextInputType.emailAddress,
                          decoration: const InputDecoration(
                              hintText: "Email address",
                              prefixIcon: Icon(IconlyLight.message)),
                          onFieldSubmitted: (value) async {
                            FocusScope.of(context)
                                .requestFocus(_passwordFocusNode);
                          },
                          validator: (value) {
                            return MyValidators.emailValidator(value);
                          },
                        ),
                        const SizedBox(
                          height: 16.0,
                        ),
                        TextFormField(
                          controller: _passwordController,
                          focusNode: _passwordFocusNode,
                          obscureText: obscureText,
                          textInputAction: TextInputAction.next,
                          keyboardType: TextInputType.visiblePassword,
                          decoration: InputDecoration(
                              hintText: "**********",
                              suffixIcon: IconButton(
                                  onPressed: () {
                                    setState(() {
                                      obscureText = !obscureText;
                                    });
                                  },
                                  icon: Icon(obscureText
                                      ? Icons.visibility
                                      : Icons.visibility_off)),
                              prefixIcon: Icon(IconlyLight.lock)),
                          onFieldSubmitted: (value) async {
                            FocusScope.of(context)
                                .requestFocus(_repeatPasswordFocusNode);
                          },
                          validator: (value) {
                            return MyValidators.passwordValidator(value);
                          },
                        ),
                        const SizedBox(
                          height: 16.0,
                        ),
                        TextFormField(
                          controller: _repeatPasswordController,
                          focusNode: _repeatPasswordFocusNode,
                          obscureText: obscureText,
                          textInputAction: TextInputAction.next,
                          keyboardType: TextInputType.visiblePassword,
                          decoration: InputDecoration(
                              hintText: "Repeat password",
                              suffixIcon: IconButton(
                                  onPressed: () {
                                    setState(() {
                                      obscureText = !obscureText;
                                    });
                                  },
                                  icon: Icon(obscureText
                                      ? Icons.visibility
                                      : Icons.visibility_off)),
                              prefixIcon: Icon(IconlyLight.lock)),
                          validator: (value) {
                            return MyValidators.repeatPasswordValidator(
                                value: value,
                                password: _passwordController.text);
                          },
                          onFieldSubmitted: (value) async {
                            FocusScope.of(context)
                                .requestFocus(_phoneNumberFocusNode);
                          },
                        ),
                        const SizedBox(
                          height: 16.0,
                        ),
                        TextFormField(
                          controller: _phoneNumberController,
                          focusNode: _phoneNumberFocusNode,
                          textInputAction: TextInputAction.next,
                          keyboardType: TextInputType.phone,
                          decoration: const InputDecoration(
                              hintText: "Phone Number",
                              prefixIcon: Icon(IconlyLight.call)),
                          onFieldSubmitted: (value) async {
                            FocusScope.of(context)
                                .requestFocus(_locationFocusNode);
                          },
                          validator: (value) {
                            return MyValidators.phoneNumberValidator(value);
                          },
                        ),
                        const SizedBox(
                          height: 16.0,
                        ),
                        TextFormField(
                          controller: _locationController,
                          focusNode: _locationFocusNode,
                          textInputAction: TextInputAction.done,
                          keyboardType: TextInputType.streetAddress,
                          decoration: const InputDecoration(
                              hintText: "Location",
                              prefixIcon: Icon(IconlyLight.location)),
                          validator: (value) {
                            return MyValidators.locationValidator(value);
                          },
                        ),
                        const SizedBox(
                          height: 32.0,
                        ),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.red,
                                elevation: 5,
                                padding: EdgeInsets.all(12.0),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12.0),
                                )),
                            icon: const Icon(
                              Icons.login,
                              color: Colors.white,
                            ),
                            label: const Text(
                              "Signup",
                              style: TextStyle(color: Colors.white),
                            ),
                            onPressed: () async {
                              if (_pickedImage == null) {
                                Fluttertoast.showToast(
                                    msg: "Please select an image");
                              }
                              await _registerFCT();
                            },
                          ),
                        ),
                      ],
                    )),
              ),
            ],
          ),
        ),
      )),
    );
  }
}
