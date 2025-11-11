import 'dart:convert';
import 'dart:io';

import 'package:bdcloud_rtc/brtc_room_config.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Listener room info
enum BaiduRTCRoomDelegate {
  onRoomEventUpdate,
  onPeerConnectStateUpdate,
  onStreamInfoUpdate,
  onErrorInfoUpdate,
  onEngineStatisticsInfo,
  onRoomDataMessage,
}

typedef ListenerValue<P> = void Function(
    BaiduRTCRoomDelegate type, int event, P? params);

/// Listener object
class BRTCRoomListener {
  Set<ListenerValue> listeners = Set();

  BRTCRoomListener(MethodChannel channel) {
    channel.setMethodCallHandler((methodCall) async {
      var arguments;
      if (!kIsWeb && Platform.isWindows) {
        arguments = methodCall.arguments;
      } else {
        arguments = jsonDecode(methodCall.arguments);
      }
      switch (methodCall.method) {
        case 'onBRTCCallback':
          String typeStr = arguments['type'];
          var params = arguments['params'];

          BaiduRTCRoomDelegate? type;

          for (var item in BaiduRTCRoomDelegate.values) {
            if (item.toString().replaceFirst("BaiduRTCRoomDelegate.", "") ==
                typeStr) {
              type = item;
              break;
            }
          }
          if (type == null) {
            throw MissingPluginException();
          }

          if (Platform.isAndroid) {
            dealAndroid(type, params);
          } else if (Platform.isIOS) {
            dealIOS(type, params);
          }

          break;
        default:
          throw MissingPluginException();
      }
    });
  }

  void dealAndroid(BaiduRTCRoomDelegate type, var params) {
    int eventCode = params['eventCode'];
    for (var item in listeners) {
      item(type, eventCode, params);
    }
  }

  void dealIOS(BaiduRTCRoomDelegate type, var params) {
    int eventCode = params['eventCode'];
    for (var item in listeners) {
      item(type, eventCode, params);
    }
  }

  void addListener(ListenerValue function) {
    listeners.add(function);
  }

  void removeListener(ListenerValue function) {
    listeners.remove(function);
  }
}
