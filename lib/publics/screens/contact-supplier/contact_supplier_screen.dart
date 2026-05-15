import 'dart:io';
import 'package:flutter/material.dart';
import 'package:mailer/mailer.dart';
import 'package:mailer/smtp_server.dart';
import 'package:mailer/smtp_server/gmail.dart';
import 'package:pdf/pdf.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';

import 'package:barika/constants/colors.dart';
import 'package:barika/models/product_model.dart';
import 'package:barika/publics/widgets/text_widget.dart';

import '../../../components/utils.dart';
import '../../../constants/language_constants.dart';

class ContactSupplierScreen extends StatefulWidget {
  ContactSupplierScreen({Key? key, required this.productModel})
      : super(key: key);
  ProductModel? productModel;
  @override
  State<ContactSupplierScreen> createState() => _ContactSupplierScreenState();
}

class _ContactSupplierScreenState extends State<ContactSupplierScreen> {
  bool _checkbox = false;
  bool _checkAgreement = true;
  TextEditingController _textQuestionController = TextEditingController(
      text:
          "Hi, I’m interested in your product. I would like some more details.I look forward to your reply.");

  Future<void> sendProductInfoToSeller(String text) async {
    // Bir PDF dosyası oluştur ve ürün bilgilerini bu dosyaya ekle
    final pw.Document pdf = pw.Document();

    // PDF dosyasına bir başlık ekle
    pdf.addPage(pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) => <pw.Widget>[
              pw.Header(
                  level: 0,
                  child: pw.Text('Tüm Ürünler',
                      style: pw.TextStyle(fontSize: 22))),
            ]));

    // Tüm ürünleri PDF dosyasına ekle
    //for (var product in products) {
    final String? imageUrl = widget.productModel?.productImage;
    final NetworkImage imageProvider = NetworkImage(imageUrl!);
    //final Uint8List imageData = await imageProvider ;
    /*final pw.MemoryImage image = pw.MemoryImage(
      imageData.buffer.asUint8List(),
    );*/

    pdf.addPage(pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) => <pw.Widget>[
              pw.Header(
                  level: 1,
                  child: pw.Text("${widget.productModel?.productDescription}",
                      style: pw.TextStyle(fontSize: 18))),
              pw.Paragraph(
                  text: "${widget.productModel?.productDescription}"),
              pw.Paragraph(
                  text: 'Fiyat: ${widget.productModel?.productOriginalPrice}'),
              pw.SizedBox(height: 20),
              /*pw.Image(pw.MemoryImage(
                File("${imageProvider}").readAsBytesSync(),
              )),*/
            ]));
    //}

    // PDF dosyasını cihazın belgeler dizinine kaydet
    final Directory docDir = await getApplicationDocumentsDirectory();
    final String docPath = docDir.path;
    final String filePath = '$docPath/urunler.pdf';
    final File file = File(filePath);
    await file.writeAsBytes(await pdf.save());

    // E-posta gönderme işlemini yapacak SMTP sunucus
    final SmtpServer smtpServer =
        gmail('abamele90@gmail.com', 'bcoxwyhwmezupmkd');

    // E-posta gönderme işlemini yap
    final Message message = Message()
      ..from = Address('abamele90@gmail.com', 'abamele90@gmail.com')
      ..recipients.add('a.attaher@outlook.com')
      ..subject =
          'You received new messages from customer. Please check your messages.'
      ..text = 'Bu bir test e-postasıdır.'
      ..html = '''
              <!DOCTYPE html> 
               <html>
                 <head>
                   <meta charset="utf-8">
                   <meta name="viewport" content="width=device-width, initial-scale=1">
                      <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet">
                      <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"></script>
                    <title>Card Örneği</title>
                     <style>
                          .card {
                              background-color: #f9f9f9;
                              border: 1px solid #ddd;
                              border-radius: 4px;
                              align-items: center;
                              justify-content: center;
                              margin-bottom: 10px;
                              width: 25rem;
                              height: auto;
                              align-self: center;
                              float: left;
                              
                
                           }
                          .card-title {
                              font-size: 18px;
                              padding: 8px 12px;
                          }
                          .card-body {
                              font-size: 14px;
                              width: 100%;
                              box-shadow: 0 4px 8px 0 rgba(0, 0, 0, 0.2), 0 6px 20px 0 rgba(0, 0, 0, 0.19);
                              aspect-ratio: 16/9;
                              background-color: #ffffff;
                          }
                          
                     </style>
                 </head>
               <body>
                  <div class="container mt-3">
                    <h2>${text}</h2>
                      <div class="card" style="width:400px">
                      <img class="card-img-top" src="${widget.productModel?.productImage}" alt="Card image" style="width:100%" style="height:30%">
                      <div class="card-body">
                      <p class="card-title">${widget.productModel?.productDescription}</p>
                      <p class="card-title">\$${widget.productModel?.productOriginalPrice}</p>
                      <p class="card-title">Min.order: ${widget.productModel?.orderQuantity} pieces/s</p>
                    </div>
                    </div>
                    <br>
                  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js"></script>
               </body>
               </html>
      ''';

    /*..attachments.add(FileAttachment(file)
          //..writeAsBytesSync(resizedImageData),
          );*/

    try {
      final sendReport = await send(message, smtpServer);
      print('E-posta gönderildi: ${sendReport.toString()}');
    } on MailerException catch (e) {
      print('E-posta gönderme hatası: ${e.toString()}');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Utils(context).getTheme;
    Size size = Utils(context).screensSize;
    Color color = Utils(context).color;
    return Scaffold(
      backgroundColor: greyWhiteColor,
      appBar: AppBar(
        backgroundColor: kPrimaryColor,
        elevation: 0.0,
        title: Text("Send Supplier"),
      ),
      body: ListView(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 15.0, top: 25),
                child: TextWidget(
                  text: "${translation(context).to}:",
                  textSize: 20,
                  color: Colors.black,
                  isTile: true,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  child: CircleAvatar(
                    backgroundImage: AssetImage("assets/profile-image.jpg"),
                    radius: 30,
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 8.0, top: 25),
                    child: Text(
                      "Aba Mele | Barika",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ),
              )
            ],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.all(15.0),
                child: FancyShimmerImage(
                  imageUrl: "${widget.productModel?.productImage}",
                  width: size.width * 0.27,
                  height: size.height * 0.12,
                  boxFit: BoxFit.fill,
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text("${widget.productModel?.productDescription}"),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 15,
          ),
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextWidget(
                  text: "${translation(context).quantity}: ",
                  textSize: 20,
                  color: Colors.black,
                  isTile: true,
                ),
              ),
              Expanded(
                flex: 3,
                child: TextFormField(
                  validator: (value) {
                    if (value!.isEmpty) {
                      return '${translation(context).thisFieldIsRequired}';
                    } else {
                      return null;
                    }
                  },
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  decoration: InputDecoration(
                      hintText: 'ex: 2000', border: OutlineInputBorder()),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextWidget(
                  text: "Pieces/s",
                  textSize: 20,
                  color: Colors.black,
                ),
              )
            ],
          ),
          SizedBox(
            height: 15,
          ),
          Card(
            elevation: 0.0,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        "*",
                        style: TextStyle(color: Colors.redAccent, fontSize: 24),
                      ),
                    ),
                    TextWidget(
                      text: "${translation(context).detailedRequirement}:",
                      color: color,
                      textSize: 24,
                      isTile: true,
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text("${translation(context).textFiledExplication}"),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextFormField(
                    controller: _textQuestionController,
                    maxLines: 5,
                    decoration: InputDecoration(
                        hintText: 'Please type in',
                        border: OutlineInputBorder()),
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'Please enter message';
                      } else {
                        return null;
                      }
                    },
                  ),
                ),
                SizedBox(
                  height: 5.0,
                ),
                Text("")
              ],
            ),
          ),
          ListTile(
            leading: Checkbox(
              value: _checkbox,
              onChanged: (value) {
                setState(() => _checkbox = !_checkbox);
              },
            ),
            title: Text("${translation(context).recommendMatching}"),
          ),
          ListTile(
            leading: Checkbox(
              value: _checkAgreement,
              onChanged: (value) {
                setState(() => _checkAgreement = !_checkAgreement);
              },
            ),
            title: Text("${translation(context).agreeToShare}"),
          ),
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: Text("${translation(context).makeSureText}"),
          ),
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: MaterialButton(
              height: 55,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextWidget(
                    text: "${translation(context).sendInquiryNow}",
                    color: Colors.white,
                    textSize: 17,
                    isTile: true,
                  ),
                ],
              ),
              color: crimsonColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  30,
                ),
              ),
              onPressed: () {
                sendProductInfoToSeller(_textQuestionController.text);
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(""),
          )
        ],
      ),
    );
  }
}
//Submission successful!
//Check supplier quotes via Email or Message Center