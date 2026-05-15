import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:whatsapp_unilink/whatsapp_unilink.dart';

import '../../../constants/colors.dart';

class WhatsappButton extends StatelessWidget {
      WhatsappButton({Key? key}) : super(key: key);

      launchWhatsApp() async {
        final link = WhatsAppUnilink(
          phoneNumber: '+90-(531)9453804',
          text: "Bonjour je suis intéressé par vos produits, merci de me contacter.",
        );
        await launch('$link');
      }

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      backgroundColor: kPrimaryColor,
      child: Icon(FontAwesomeIcons.whatsapp, size: 40,),
      onPressed: (){
        launchWhatsApp();
      },
    );
  }
}
