import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

class UploadBannerWidget extends StatefulWidget {
  const UploadBannerWidget({Key? key}) : super(key: key);
  static const String routeName = "\UpoladBannersWidget";

  @override
  State<UploadBannerWidget> createState() => _UploadBannerWidgetState();
}

class _UploadBannerWidgetState extends State<UploadBannerWidget> {
  dynamic image;
  pickImage() async {
    FilePickerResult? result = await FilePicker.platform
        .pickFiles(allowMultiple: false, type: FileType.image);

    if (result != null) {
      setState(() {
        image = result.files.first.bytes;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            alignment: Alignment.topLeft,
            padding: const EdgeInsets.all(10),
            child: const Text(
              'Banners',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 36,
              ),
            ),
          ),
          Divider(
            color: Colors.grey,
          ),
          Row(
            children: [
              Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      height: 140,
                      width: 140,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade500,
                        border: Border.all(color: Colors.grey.shade500),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(child: Text("Banners")),
                    ),
                  ),
                  ElevatedButton(
                      onPressed: () {
                        pickImage();
                      },
                      child: Text("Upload Image"))
                ],
              ),
              ElevatedButton(onPressed: () {}, child: Text("Save"))
            ],
          ),
        ],
      ),
    );
  }
}
