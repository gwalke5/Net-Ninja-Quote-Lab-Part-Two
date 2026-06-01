//import 'package:flutter/gestures.dart';
import 'package:http/http.dart';
import 'dart:convert';
import 'package:intl/intl.dart';

class WorldTime {

  String location; // location name for UI
  String time = ''; // the time in that location
  String flag; // url to an asset flag icon
  String url; // location url for api endpoint
  bool isDaytime = true; // true or false if daytime or not

  WorldTime({ required this.location, required this.flag, required this.url});

  Future<void> getTime() async {

    try{
      // make the request
      Response response = await get(Uri(scheme:'https', host:'timeapi.io', path:'api/v1/timezone/zone', query: 'timezone=$url'));
      print('fffffffffffffffff');
      print(response.body);
      Map data = jsonDecode(response.body);

      // get properties from json
      String datetime = data['utc_time'];
      String offset = data['local_time'].substring(26, 29);

      // create DateTime object
      DateTime now = DateTime.parse(datetime);
      now = now.add(Duration(hours: int.parse(offset)));
      print('lijoijoijoij');
      print(now);

      // set the time property
      isDaytime = now.hour > 6 && now.hour < 20 ? true : false;
      time = DateFormat.jm().format(now);
    }
    catch (e) {
      print(e);
      time = 'could not get time';
    }

  }

}