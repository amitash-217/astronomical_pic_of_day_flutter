import 'dart:convert';

// import 'package:apod/logger.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ToolbarWrapper {
  DateTime date = DateTime.now();
  bool _fetched = false;
  bool _imagePresent = false;
  String _imageUrl = '';
  String _description = '';

  set updateFetched(bool val) {
    _fetched = val;
  }

  bool get isFetched {
    return _fetched;
  }

  bool get imagePresent {
    return _imagePresent;
  }

  String get description {
    return _description;
  }

  String getFormattedDate() {
    int month = date.month;
    String formattedMonth =
        (month > 9) ? month.toString() : '0${month.toString()}';
    int day = date.day;
    String formattedDay = (day > 9) ? day.toString() : '0${day.toString()}';
    return '${date.year.toString()}-$formattedMonth-$formattedDay';
  }

  bool isBeforeToday() {
    DateTime today = DateTime.now();
    if (date.year < today.year) {
      return true;
    } else if (date.year == today.year) {
      if (date.month < today.month) {
        return true;
      } else if (date.month == today.month) {
        if (date.day < today.day) {
          return true;
        }
      }
    }
    return false;
  }

  Uri _getUrl() {
    // https://api.nasa.gov/planetary/apod?api_key=ECFy7RhZ6S9Dsb2DG9r1ypjgZi2uuZSetEitb1Fo&hd=True&date=2025-08-15
    return Uri.parse(
        'https://api.nasa.gov/planetary/apod?api_key=ECFy7RhZ6S9Dsb2DG9r1ypjgZi2uuZSetEitb1Fo&hd=True&date=${getFormattedDate()}');
  }

  Future<void> fetchImageMetadata() async {
    var response = await http.get(_getUrl());
    Map<String, dynamic> jsonBody =
        jsonDecode(response.body) as Map<String, dynamic>;
    _fetched = true;
    _imagePresent = jsonBody['media_type'] == 'image';
    _description = jsonBody['explanation'] ?? '';
    if (_imagePresent) {
      _imageUrl = jsonBody['hdurl'] ?? jsonBody['url'] ?? '';
    }
    // Logger().log('Image metadata fetched');
    // Logger().log('body: ${response.body}');
  }

  Image fetchImage(BuildContext context, {BoxConstraints? constraints}) {
    return Image.network(
      width: (constraints != null) ? constraints.maxWidth : null,
      height: (constraints != null) ? constraints.maxHeight : null,
      fit: BoxFit.contain,
      _imageUrl,
      loadingBuilder: (BuildContext context, Widget child,
          ImageChunkEvent? loadingProgress) {
        if (loadingProgress == null) {
          // Image is fully loaded
          return child;
        } else {
          // While loading, show a CircularProgressIndicator
          return Center(
            child: CircularProgressIndicator(
              value: loadingProgress.expectedTotalBytes != null
                  ? loadingProgress.cumulativeBytesLoaded /
                      loadingProgress.expectedTotalBytes!
                  : null,
            ),
          );
        }
      },
      errorBuilder:
          (BuildContext context, Object error, StackTrace? stackTrace) {
        return const Center(child: Text('Failed to load image'));
      },
    );
  }
}
