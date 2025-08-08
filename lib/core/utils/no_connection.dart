import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';

class NoInternet {
  final Connectivity _connectivity = Connectivity();

  Future<List<ConnectivityResult>> checkConnectivity() async {
    List<ConnectivityResult> result = [];
    try {
      result = await _connectivity.checkConnectivity();
    } on PlatformException catch (e) {
      debugPrint(e.toString());
    }

    return result;
  }
}

enum ConnectivityStatus { WiFi, Cellular, Offline }

class ConnectivityService {
  // Create our public controller
  StreamController<ConnectivityStatus> connectionStatusController = StreamController<ConnectivityStatus>();

  ConnectivityService() {
    Connectivity().onConnectivityChanged.listen((List<ConnectivityResult> result) {
      if (result != [ConnectivityResult.none]) {
      }
      connectionStatusController.add(_getStatusFromResult(result));
    });
  }

  // Convert from the third part enum to our own enum
  ConnectivityStatus _getStatusFromResult(List<ConnectivityResult> results) {
    if (results.isEmpty) {
      return ConnectivityStatus.Offline; // Assuming offline if list is empty
    }

    ConnectivityStatus status = _getStatusFromSingleResult(results[0]);

    // Iterate through the rest of the results
    for (int i = 1; i < results.length; i++) {
      ConnectivityStatus currentStatus = _getStatusFromSingleResult(results[i]);
      if (currentStatus.index > status.index) {
        status = currentStatus;
        //Check status for Wifi or cellular.
        if (status != ConnectivityStatus.Offline) {
          break;
        }
      }
    }

    return status;
  }

  // Helper function to convert a single ConnectivityResult to ConnectivityStatus
  ConnectivityStatus _getStatusFromSingleResult(ConnectivityResult result) {
    switch (result) {
      case ConnectivityResult.mobile:
        return ConnectivityStatus.Cellular;
      case ConnectivityResult.wifi:
        return ConnectivityStatus.WiFi;
      case ConnectivityResult.none:
        return ConnectivityStatus.Offline;
      default:
        return ConnectivityStatus.Offline;
    }
  }

  static Future<bool> isConnected() async {
    var connectivityResult = await (Connectivity().checkConnectivity());
    if (connectivityResult.contains(ConnectivityResult.none)) {
      return false;
    }
    return true;
  }

}


