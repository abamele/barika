import 'package:barika/publics/widgets/rounded-tems-folder/text_field_container.dart';
import 'package:flutter/material.dart';

import '../../../constants/colors.dart';

class RoundedInputField extends StatefulWidget {
  RoundedInputField(
      {Key? key,
      this.hintText,
      this.icon = Icons.person,
      required this.validator,
      required this.onSaved})
      : super(key: key);
  final String? hintText;
  final IconData icon;
  final Function validator;
  final Function onSaved;

  @override
  State<RoundedInputField> createState() => _RoundedInputFieldState();
}

class _RoundedInputFieldState extends State<RoundedInputField> {
  @override
  Widget build(BuildContext context) {
    return TextFieldContainer(
      child: TextFormField(
        cursorColor: kPrimaryColor,
        decoration: InputDecoration(
            icon: Icon(
              widget.icon,
              color: kPrimaryColor,
            ),
            hintText: widget.hintText,
            hintStyle: const TextStyle(fontFamily: 'OpenSans'),
            border: InputBorder.none),
        validator: (value) {
          widget.validator();
          /*if (value!.isEmpty || !value.contains('@')) {
            return 'Please Enter valid Email';
          } else {
            return null;
          }*/
        },
        onSaved: (value) {
          widget.onSaved();
        },
      ),
    );
  }
}
