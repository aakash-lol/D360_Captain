// D360 Bouncers Captain App
// Developer: Abhishek | LYFAUX
// Copyright © 2026 LYFAUX. All rights reserved.

import 'package:d360captain/utils/core_export.dart';

const kLogTag = "[d360captain]";
const kLogEnable = true;
DateTime? loginClickTime;

void printLog(dynamic data) {
  if (kLogEnable) {
    if (kDebugMode) {
      print("$kLogTag${data.toString()}");
    }
  }
}

bool isRedundentClick(DateTime currentTime){
  if(loginClickTime==null){
    loginClickTime = currentTime;
    return false;
  }
  if(currentTime.difference(loginClickTime!).inSeconds<3){//set this difference time in seconds
    return true;
  }

  loginClickTime = currentTime;
  return false;
}