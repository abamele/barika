import 'dart:io';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../exceptions/image_picker_exception.dart';
import '../exceptions/local_file_handling_exception.dart';

Future<String> chooseImagesFromLocalFile(
  BuildContext context, {
  int maxSizeInKB = 1024,
  int minSizeInKB = 5,
}) async {
/*  if (Platform.isAndroid) {
    final androidInfo = await DeviceInfoPlugin().androidInfo;
    if (androidInfo.version.sdkInt <= 33) {
      /// use [Permissions.storage.status]
    }  else {
      /// use [Permissions.photos.status]
    }
  }*/
  String imageUrl = "";
  // permision
  final PermissionStatus photoPermissionStatus =
      await Permission.camera.request();

  if (!photoPermissionStatus.isGranted) {
    throw LocalFileHandlingStorageReadPermissionDeniedException(
        message: "Permission required to read storage, please give permission");
  }

  final imgPicker = ImagePicker();
  final imgSource = await showDialog(
      context: context,
      builder: (_) => AlertDialog(
            title: Text("Choose image source"),
            content: Row(
              mainAxisAlignment: MainAxisAlignment.center,
                children: [
              // button for pick image from camera
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context, ImageSource.camera);
                    },
                    child: Text('Camera')),
              ),
              // button for pick image from gallery
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context, ImageSource.gallery);
                    },
                    child: Text('Gallery')),
              )
            ]),
          ));

  if (imgSource == null)
    throw LocalImagePickingInvalidImageException(
        message: "No image source selected");
  final PickedFile? imgPicked = await imgPicker.getImage(source: imgSource);
  if (imgPicked == null) {
    throw LocalImagePickingInvalidImageException();
  } else {
    final fileLength = await File(imgPicked.path).length();
    if (fileLength > (maxSizeInKB * 1024) ||
        fileLength < (minSizeInKB * 1024)) {
      throw LocalImagePickingFileSizeOutOfBoundsException(
          message: "Image size should not exceed 1MB");
    } else {
      return imgPicked.path;
    }
  }
}
