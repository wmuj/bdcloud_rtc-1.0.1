import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';

import 'brtc_room_config.dart';

class BRTCCloudVideoView extends StatefulWidget {
  final ValueChanged<int>? onViewCreated;
  final String? viewType;
  final BRTCVideoParams? videoParam;
  final Set<Factory<OneSequenceGestureRecognizer>>? gestureRecognizers;
  BRTCVideoViewController? videoViewController;
  UiKitView? uiKitView;

  BRTCCloudVideoView({Key? key,
    this.viewType,
    this.videoParam,
    this.onViewCreated,
    this.gestureRecognizers})
      : super(key: key);

  @override
  State<StatefulWidget> createState() =>
      BRTCCloudVideoViewState(super.key, this.viewType, this.videoParam);
}

class BRTCCloudVideoViewState extends State<BRTCCloudVideoView> {
  int? textureId;
  BRTCVideoParams? videoParam;
  String? channelType;
  static const String TAG = "[Flutter] BRTCCloudVideoView ";

  BRTCCloudVideoViewState(Key? key, String? viewType,
      BRTCVideoParams? textureParam) {
    videoParam = textureParam;
    if (viewType != null) {
      channelType = viewType;
    }
    if (Platform.isIOS) {
      if (key == ValueKey("LocalView")) {
        channelType = BRTCCloudConfig.BRTC_Video_Local_View_Channel;
      } else {
        channelType = BRTCCloudConfig.BRTC_Video_Remote_View_Channel;
      }
    } else if (Platform.isAndroid) {
      channelType = BRTCCloudConfig.BRTC_Video_SurfaceView_Channel;
    }
    print(TAG + ", BRTCCloudVideoViewState (), viewId=" +
        videoParam!.viewId.toString() +
        ",isLocal=" + videoParam!.isLocal.toString() +
        ",type=" + channelType.toString());
  }

  @override
  void initState() {
    print(TAG + " initState ()........" + "(" + videoParam!.viewId.toString() + "," + channelType.toString() + ")");
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    print(TAG + " didChangeDependencies ()........" + "(" + videoParam!.viewId.toString() + "," + channelType.toString() + ")");
  }

  @override
  void deactivate() {
    // TODO: implement deactivate

    print(TAG + " deactivate ()........" + "(" + videoParam!.viewId.toString() + "," + channelType.toString() + ")"
        + "controller isnull=" + (widget.videoViewController == null).toString());
    if (widget.videoViewController == null) {
      if (Platform.isAndroid) {
        widget.videoViewController = BRTCVideoViewController(
            BRTCCloudConfig.BRTC_Video_SurfaceView_Channel,
            videoParam!.viewId);
      }else {
        if (videoParam!.isLocal) {
          widget.videoViewController = BRTCVideoViewController(
              BRTCCloudConfig.BRTC_Video_Local_View_Channel,
              videoParam!.viewId);
        } else {
          widget.videoViewController = BRTCVideoViewController(
              BRTCCloudConfig.BRTC_Video_Remote_View_Channel,
              videoParam!.viewId);
        }
      }
    }
    widget.videoViewController!.destroyPlatView();
    widget.videoViewController = null;
    widget.uiKitView = null;
    super.deactivate();
  }

  @override
  void dispose() {
    print(TAG + " dispose ()........" + "(" + videoParam!.viewId.toString() + "," + channelType.toString() + ")");
    super.dispose();
  }

  @override
  void didUpdateWidget(BRTCCloudVideoView oldWidget) {
    super.didUpdateWidget(oldWidget);
    print(TAG + " didUpdateWidget (), viewId=" +
        videoParam!.viewId.toString() +
        ",isLocal=" +
        videoParam!.isLocal.toString());
    if (videoParam != null) {
      if (videoParam!.width != 0 && videoParam!.height != 0) {
        if (Platform.isAndroid) {
          widget.videoViewController = BRTCVideoViewController(
              BRTCCloudConfig.BRTC_Video_SurfaceView_Channel,
              videoParam!.viewId);
          widget.videoViewController!.setLayoutParams(
              videoParam!.x,
              videoParam!.y,
              videoParam!.width,
              videoParam!.height);
          // widget.videoViewController!.changeSurfaceSize(
          //     videoParam!.width,
          //     videoParam!.height);
        } else {
          if (videoParam!.isLocal) {
            widget.videoViewController = BRTCVideoViewController(
                BRTCCloudConfig.BRTC_Video_Local_View_Channel,
                videoParam!.viewId);
            widget.videoViewController!.setLayoutParams(
                videoParam!.x,
                videoParam!.y,
                videoParam!.width,
                videoParam!.height);
            // widget.videoViewController!.changeSurfaceSize(
            //     videoParam!.width,
            //     videoParam!.height);
          } else {
            widget.videoViewController = BRTCVideoViewController(
                BRTCCloudConfig.BRTC_Video_Remote_View_Channel,
                videoParam!.viewId);
            widget.videoViewController!.setLayoutParams(
                videoParam!.x,
                videoParam!.y,
                videoParam!.width,
                videoParam!.height);
            // widget.videoViewController!.changeSurfaceSize(
            //     videoParam!.width,
            //     videoParam!.height);
          }
        }
      }
    }
  }

  void _onPlatformViewCreated(int id) {
    if (videoParam != null) {
      videoParam!.viewId = id;
    }
    widget.onViewCreated!(id);
  }

  /**
   * 此处是为了创建一个对应的平台View
   */
  @override
  Widget build(BuildContext context) {
    if (channelType == BRTCCloudConfig.BRTC_VideoView_Texture) {
      if (textureId != null) {
        return Texture(textureId: textureId!);
      }
      return Container();
    }
    if (Platform.isAndroid) {
      return AndroidView(
        viewType: channelType.toString(),
        onPlatformViewCreated: _onPlatformViewCreated,
        gestureRecognizers: widget.gestureRecognizers,
        creationParams: <String, dynamic>{
          "x": videoParam!.x,
          "y": videoParam!.y,
          "width": videoParam!.width,
          "height": videoParam!.height
        },
        creationParamsCodec: const StandardMessageCodec(),
      );
    } else if (Platform.isIOS) {
      widget.uiKitView = UiKitView(
        viewType: channelType.toString(),
        onPlatformViewCreated: _onPlatformViewCreated,
        gestureRecognizers: widget.gestureRecognizers,
        creationParams: <String, dynamic>{
          "x": videoParam!.x,
          "y": videoParam!.y,
          "width": videoParam!.width,
          "height": videoParam!.height
        },
        creationParamsCodec: const StandardMessageCodec(),
      );
      return widget.uiKitView!;
    } else {
      return Center(
        child: Text(
          "This platform does not support `Platform View`",
          style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
        ),
      );
    }
  }
}

class BRTCVideoViewController {
  final MethodChannel _channel;

  BRTCVideoViewController(String channelType, int viewId)
      : _channel = new MethodChannel(channelType + '_$viewId');

  Future<void> setLocalDisplay() {
    return _channel.invokeMethod('setLocalDisplay');
  }

  Future<void> setRemoteDisplay() {
    return _channel.invokeMethod('setRemoteDisplay');
  }

  Future<void> setRemoteDisplayWithUserId(int userId) {
    return _channel
        .invokeMethod('setRemoteDisplayWithUserId', {"userId": userId});
  }

  Future<void> updateDisplay(int userId) {
    return _channel
        .invokeMethod('updateDisplay', {"userId": userId});
  }

  Future<void> setLayoutParams(int x, int y, int width, int height) {
    return _channel.invokeMethod(
        'setLayoutParams', {"x": x, "y": y, "width": width, "height": height});
  }

  Future<void> changeSurfaceSize(int width, int height) {
    return _channel
        .invokeMethod('changeSurfaceSize', {"width": width, "height": height});
  }

  Future<void> destroyPlatView() {
    print("[Flutter] BRTCVideoViewController destroyPlatView " + _channel.name.toString());
    return _channel.invokeMethod('destroyPlatView');
  }
}
