import 'package:flutter/material.dart';

import '../config/router/navigation_services.dart';

Widget backButton(BuildContext context, Color color) {
  return IconButton(
      onPressed: () {
        NavigateBy.pop(context);
      },
      icon: Icon(
        Icons.arrow_back,
        color: color,
        size: 28.0,
      ));
}
