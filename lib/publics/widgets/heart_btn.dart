import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';

import '../../components/utils.dart';


class HeartBtn extends StatelessWidget {
  const HeartBtn({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    //final theme = Utils(context).getTheme;
    //Size size = Utils(context).screensSize;
    Color color = Utils(context).color;
    return GestureDetector(
      onTap: () {},
      child: Icon(
        IconlyLight.bag2,
        color: color,
        size: 22,
      ),
    );
  }
}
