import 'dart:io';
import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shimmer/shimmer.dart';
import 'package:shop_arena_sellers/api_consumer.dart';
import 'package:shop_arena_sellers/global/global.dart';
import 'package:shop_arena_sellers/models/brands.dart';
import 'package:shop_arena_sellers/root_screen.dart';
import 'package:shop_arena_sellers/splashScreen/splash_screen.dart';
import 'package:shop_arena_sellers/widgets/progress_bar.dart';
import 'package:firebase_storage/firebase_storage.dart' as fStorage;

import '../providers/theme_provider.dart';
import '../widgets/title_text.dart';

class UploadItemsScreen extends StatefulWidget {

  Brands? model;

  UploadItemsScreen({this.model});

  @override
  State<UploadItemsScreen> createState() => _UploadItemsScreenState();
}

class _UploadItemsScreenState extends State<UploadItemsScreen> {
  Uint8List? imageFileUint8List;
  String downloadUrlImage = "";
  String itemUniqueId = DateTime.now().millisecondsSinceEpoch.toString();
  TextEditingController itemInfoTextEditingController = TextEditingController();
  TextEditingController itemTitleTextEditingController =
      TextEditingController();
  TextEditingController itemDescriptionTextEditingController =
      TextEditingController();
  TextEditingController itemPriceTextEditingController =
      TextEditingController();
  bool uploading = false;

  uploadFormScreen() {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            onPressed: () {
              Navigator.push(
                  context, MaterialPageRoute(builder: (c) => RootScreen()));
            },
            icon: Icon(Icons.arrow_back_rounded)),
        title: Shimmer.fromColors(
            period: const Duration(seconds: 20),
            baseColor: Colors.purple,
            highlightColor: Colors.red,
            child: const TitleTextWidget(
              label: "Upload New Item",
              fontSize: 20,
            )),
        centerTitle: true,
      ),
      body: ListView(
        children: [
          uploading == true ? linearProgressBar() : Container(),
          //image
          SizedBox(
            height: 230,
            width: MediaQuery.of(context).size.width * 0.8,
            child: Center(
              child: imageFileUint8List != null ? Image.memory(imageFileUint8List!) : const Icon(Icons.image_not_supported, color: Colors.grey, size: 40,),
            ),
          ),
          const Divider(
            color: Colors.grey,
            thickness: 1,
          ),
          const SizedBox(
            height: 20,
          ),
          // brand info
          ListTile(
            leading: const Icon(Icons.perm_device_information),
            title: SizedBox(
              width: 250,
              child: TextField(
                controller: itemInfoTextEditingController,
                decoration: const InputDecoration(
                    hintText: "Item Info",
                    hintStyle: TextStyle(color: Colors.grey),
                    border: InputBorder.none),
              ),
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          ListTile(
            leading: const Icon(Icons.title),
            title: SizedBox(
              width: 250,
              child: TextField(
                controller: itemTitleTextEditingController,
                decoration: const InputDecoration(
                    hintText: "Item Title",
                    hintStyle: TextStyle(color: Colors.grey),
                    border: InputBorder.none),
              ),
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          ListTile(
            leading: const Icon(Icons.description),
            title: SizedBox(
              width: 250,
              child: TextField(
                controller: itemDescriptionTextEditingController,
                decoration: const InputDecoration(
                    hintText: "Item Description",
                    hintStyle: TextStyle(color: Colors.grey),
                    border: InputBorder.none),
              ),
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          ListTile(
            leading: const Icon(Icons.currency_rupee),
            title: SizedBox(
              width: 250,
              child: TextField(
                controller: itemPriceTextEditingController,
                decoration: const InputDecoration(
                    hintText: "Item Price",
                    hintStyle: TextStyle(color: Colors.grey),
                    border: InputBorder.none),
              ),
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          Center(
              child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30.0)),
                      backgroundColor: Colors.red),
                  onPressed: () {
                    // validate upload form
                    uploading == true ? null : validateUploadForm();
                  },
                  icon: const Icon(Icons.cloud_upload_rounded),
                  label: const Text("Upload")))
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return imageFileUint8List == null ? defaultScreen() : uploadFormScreen();
  }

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

  Future<void> localImagePicker() async {
    final ImagePicker imagePicker = ImagePicker();
    await imagePickerDialog(
        context: context,
        cameraFCT: () async {
          try{
             final pickedImage = await ImagePicker().pickImage(source: ImageSource.camera);
            if(pickedImage != null){
              String imagePath = pickedImage.path;
              imageFileUint8List = await pickedImage.readAsBytes();

              imageFileUint8List = await ApiConsumer().removeImageBackgroundApi(imagePath);

              if(mounted){
                setState(() {
                  imageFileUint8List;
                });
              }
            }
          }
          catch(errorMsg){
            setState(() {
              imageFileUint8List = null;
            });
          }
        },
        galleryFCT: () async {
          try{
            final pickedImage = await ImagePicker().pickImage(source: ImageSource.gallery);
            if(pickedImage != null){
              String imagePath = pickedImage.path;
              imageFileUint8List = await pickedImage.readAsBytes();

              imageFileUint8List = await ApiConsumer().removeImageBackgroundApi(imagePath);

              if(mounted){
                setState(() {
                  imageFileUint8List;
                });
              }
            }
          }
          catch(errorMsg){
            setState(() {
              imageFileUint8List = null;
            });
          }
        },
        removeFCT: () {
          setState(() {
            imageFileUint8List = null;
          });
        });
  }

  defaultScreen() {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Shimmer.fromColors(
            period: const Duration(seconds: 20),
            baseColor: Colors.purple,
            highlightColor: Colors.red,
            child: const TitleTextWidget(
              label: "Add New Item",
              fontSize: 20,
            )),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.add_photo_alternate_outlined,
              size: 200,
            ),
            ElevatedButton(
              onPressed: () async {
                await localImagePicker();
              },
              style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30.0)),
                  backgroundColor: Colors.red),
              child: const Text("Add New Item"),
            )
          ],
        ),
      ),
    );
  }

  validateUploadForm() async {
    if (imageFileUint8List != null) {
      if (itemInfoTextEditingController.text.isNotEmpty &&
          itemTitleTextEditingController.text.isNotEmpty &&
          itemDescriptionTextEditingController.text.isNotEmpty &&
          itemPriceTextEditingController.text.isNotEmpty) {
        setState(() {
          uploading = true;
        });
        //upload image to storage - get download url
        //upload image to storage
        String fileName = DateTime.now().millisecondsSinceEpoch.toString();
        fStorage.Reference storageRef = fStorage.FirebaseStorage.instance
            .ref()
            .child("sellersItemsImages")
            .child(fileName);
        fStorage.UploadTask uploadImageTask =
            storageRef.putData(imageFileUint8List!);
        fStorage.TaskSnapshot taskSnapshot =
            await uploadImageTask.whenComplete(() {});
        await taskSnapshot.ref.getDownloadURL().then((urlImage) {
          downloadUrlImage = urlImage;
        });

        // save brand info to database
        saveBrandInfo();
      } else {
        Fluttertoast.showToast(
            msg: "Please fill the complete form!");
      }
    } else {
      Fluttertoast.showToast(msg: "Please choose image.");
    }
  }

  saveBrandInfo() async {
    sharedPreferences = await SharedPreferences.getInstance();
    FirebaseFirestore.instance
        .collection("sellers")
        .doc(sharedPreferences!.getString("uid"))
        .collection("brands")
        .doc(widget.model!.brandID)
        .collection("items")
        .doc(itemUniqueId)
        .set({
      "itemID": itemUniqueId,
      "brandID": widget.model!.brandID.toString(),
      "sellerUID": sharedPreferences!.getString("uid"),
      "sellerName": sharedPreferences!.getString("name"),
      "itemInfo": itemInfoTextEditingController.text.trim(),
      "itemTitle": itemTitleTextEditingController.text.trim(),
      "longDescription": itemDescriptionTextEditingController.text.trim(),
      "price": itemPriceTextEditingController.text.trim(),
      "publishedDate": DateTime.now(),
      "status": "available",
      "thumbnailUrl": downloadUrlImage
    }).then((value) {
      FirebaseFirestore.instance
          .collection("items")
          .doc(itemUniqueId)
          .set({
        "itemID": itemUniqueId,
        "brandID": widget.model!.brandID.toString(),
        "sellerUID": sharedPreferences!.getString("uid"),
        "sellerName": sharedPreferences!.getString("name"),
        "itemInfo": itemInfoTextEditingController.text.trim(),
        "itemTitle": itemTitleTextEditingController.text.trim(),
        "longDescription": itemDescriptionTextEditingController.text.trim(),
        "price": itemPriceTextEditingController.text.trim(),
        "publishedDate": DateTime.now(),
        "status": "available",
        "thumbnailUrl": downloadUrlImage
      });
    });
    setState(() {
      uploading = false;
    });
    Navigator.push(context, MaterialPageRoute(builder: (c) => RootScreen()));
  }
}
