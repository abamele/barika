import 'package:barika/publics/widgets/rounded-tems-folder/text_field_container.dart';
import 'package:flutter/material.dart';

import '../../../constants/colors.dart';

class RoundedPasswordField extends StatelessWidget {
  RoundedPasswordField(
      {Key? key, required this.validator, required this.onSaved})
      : super(key: key);
  final Function validator;
  final Function onSaved;
  @override
  Widget build(BuildContext context) {
    return TextFieldContainer(
      child: TextFormField(
        obscureText: true,
        cursorColor: kPrimaryColor,
        decoration: const InputDecoration(
            icon: Icon(
              Icons.lock,
              color: kPrimaryColor,
            ),
            hintText: "Password",
            hintStyle: TextStyle(fontFamily: 'OpenSans'),
            suffixIcon: Icon(
              Icons.visibility,
              color: kPrimaryColor,
            ),
            border: InputBorder.none),
        validator: (value) {
          validator();
        },
        onSaved: (value) {
          onSaved();
        },
      ),
    );
  }
}
