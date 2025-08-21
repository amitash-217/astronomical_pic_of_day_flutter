import 'package:apod/homescreen.dart';
import 'package:apod/toolbar_wrapper.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: Homescreen(
      toolbarWrapper: ToolbarWrapper(),
    ),
  ));
}
