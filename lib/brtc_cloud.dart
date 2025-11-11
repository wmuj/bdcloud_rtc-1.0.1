import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';

import 'brtc_room_config.dart';
import 'brtc_room_listener.dart';
import 'brtc_video_view.dart';

class BaiduRtcCloud {
  static BaiduRtcCloud? bdRtcCloud;

  static BRTCRoomListener? listener;

  // plugin bdcloud_rtc method channel name
  static const String PLUGIN_METHOD_CHANNEL_BRTCCLOUD = 'BRTCCloudChannel';

  static const MethodChannel bRTCPluginChannel = MethodChannel(
      PLUGIN_METHOD_CHANNEL_BRTCCLOUD);

  static Future<String?> get platformVersion async {
    final String? version = await bRTCPluginChannel.invokeMethod(
        'getPlatformVersion');
    return version;
  }

  /**
   * 初始化实例
   */
  static Future<BaiduRtcCloud?> getInstance(BRTCInitParams params) async {
    if (bdRtcCloud == null) {
      bdRtcCloud = new BaiduRtcCloud();
      await bRTCPluginChannel.invokeMethod('initWithAppID', {
        "appId": params.appId,
        "token": params.token,
        "cpuType": params.cpuType,
        "isEnableSoLaterLoad": params.isEnableSoLaterLoad,
      });
    }
    return bdRtcCloud;
  }

  static Future<void> destroyInstance() async {
    await bRTCPluginChannel.invokeMethod('destroyInstance');
    bdRtcCloud = null;
  }

  void registerListener(ListenerValue func) {
    if (listener == null) {
      listener = BRTCRoomListener(bRTCPluginChannel);
    }
    listener!.addListener(func);
  }

  void unRegisterListener(ListenerValue func) {
    if (listener == null) {
      listener = BRTCRoomListener(bRTCPluginChannel);
    }
    listener!.removeListener(func);
  }

  /**
   * 登录房间
   */
  Future<bool?> loginBRtcRoom(BRTCLoginParams params) {
    return bRTCPluginChannel.invokeMethod('loginRtcRoom', {
      "roomId": params.roomId,
      "userId": params.userId,
      "displayName": params.displayName,
      "isCompulsive": params.isCompulsive,
    });
  }

//  Future<bool?> setBaiduRtcAppID(String appId, String tokenStr) {
//    return bRTCPluginChannel.invokeMethod(
//        'setBaiduRtcAppID', {"appId": appId, "tokenStr": tokenStr});
//  }

  /**
   * 退出房间
   */
  Future<bool?> logoutRtcRoom() {
    return bRTCPluginChannel.invokeMethod('logoutRtcRoom');
  }

  Future<void> setParamSettings(BRTCCommonParam param) async {
    return bRTCPluginChannel.invokeMethod('setParamSettings', {
      "configParams": jsonEncode(param),
    });
  }

  Future<void> setVerbose(bool bOnVerbose) {
    return bRTCPluginChannel.invokeMethod('setVerbose', {
      "bOnVerbose": bOnVerbose,
    });
  }

  Future<void> enableErrorInfoToServer(bool isEnable, String monitorEnv) {
    return bRTCPluginChannel.invokeMethod('enableErrorInfoToServer', {
      "isEnable": isEnable,
      "monitorEnv": monitorEnv,
    });
  }

  Future<void> enableStatsToServer(bool isEnable, String qualityMonitorEnv) {
    return bRTCPluginChannel.invokeMethod('enableStatsToServer', {
      "isEnable": isEnable,
      "qualityMonitorEnv": qualityMonitorEnv,
    });
  }

  /**
   * 是否服务端录制
   */
  Future<void> setRecording(bool isRecord) {
    return bRTCPluginChannel.invokeMethod('setRecording', {
      "isRecord": isRecord,
    });
  }

  /**
   * 开始推流
   */
  Future<void> startPublish() {
    return bRTCPluginChannel.invokeMethod('startPublish');
  }

  /**
   * 停止推流
   */
  Future<void> stopPublish() {
    return bRTCPluginChannel.invokeMethod('stopPublish');
  }

  /**
   * 订阅用户
   */
  Future<void> subscribeStreaming(int userId) {
    return bRTCPluginChannel.invokeMethod('subscribeStreaming', {
      "userId": userId,
    });
  }

  /**
   * 订阅用户
   */
  Future<void> subscribeStreamingWithViewId(int videoviewidx, int userId) {
    return bRTCPluginChannel.invokeMethod('subscribeStreamingWithViewId', {
      "viewId": videoviewidx,
      "userId": userId,
    });
  }

  /**
   * 停止订阅用户
   */
  Future<void> stopSubscribeStreaming(int userId) {
    return bRTCPluginChannel.invokeMethod('stopSubscribeStreaming', {
      "userId": userId,
    });
  }

  /**
   * 踢出用户
   */
  Future<void> kickOffUserWithId(int userId) {
    return bRTCPluginChannel.invokeMethod('kickOffUserWithId', {
      "userId": userId,
    });
  }

  /**
   * 禁言用户
   */
  Future<void> shutUpUserWithId(int userId) {
    return bRTCPluginChannel.invokeMethod('shutUpUserWithId', {
      "userId": userId,
      "isDisable": true,
    });
  }

  /**
   * 解禁用户
   */
  Future<void> unShutUpUserWithId(int userId) {
    return bRTCPluginChannel.invokeMethod('shutUpUserWithId', {
      "userId": userId,
      "isDisable": false,
    });
  }

  /**
   * 解散房间
   */
  Future<void> disbandRoom() {
    return bRTCPluginChannel.invokeMethod('disbandRoom');
  }

  /**
   * 开启本地预览
   */
  Future<void> startPreview() {
    return bRTCPluginChannel.invokeMethod('startPreview');
  }

  /**
   * 停止本地预览
   */
  Future<void> stopPreview() {
    return bRTCPluginChannel.invokeMethod('stopPreview');
  }

  /**
   * 设置指定的摄像头ID号
   */
  Future<void> setCameraID(int cameraId) {
    return bRTCPluginChannel.invokeMethod('setCameraID', {
      "cameraId": cameraId,
    });
  }

  /**
   * 切换前后摄像头
   */
  Future<void> switchCamera() {
    return bRTCPluginChannel.invokeMethod('switchCamera');
  }

  /**
   * 关闭/打开摄像头
   * 在关闭摄像头后，本地无法预览，且不传输本地视频数据给对方
   */
  Future<void> muteCamera(bool muted) {
    return bRTCPluginChannel.invokeMethod('muteCamera', {
      "muted": muted,
    });
  }

  /**
   * 摄像头手动聚焦
   *
   * @param positionX 触摸点相对于显示视图的横坐标(0-1.0)
   * @param positionY 触摸点相对于显示视图的纵坐标(0-1.0)
   * @discussion 摄像头手动对焦，调用isFocusSupported()判断是否支持手动聚焦
   */
  Future<void> cameraFocusWithPoint(int positionX, int positionY) {
    return bRTCPluginChannel.invokeMethod('cameraFocusWithPoint', {
      "positionX": positionX,
      "positionY": positionY,
    });
  }

  /**
   * 是否支持焦点
   */
  Future<bool?> isFocusSupported() {
    return bRTCPluginChannel.invokeMethod('isFocusSupported');
  }

  /**
   * 摄像头焦距
   *
   * @param zoomValue 变焦倍数, 1.0 - getMaxZoom 返回最大变焦倍数
   * @discussion 设置摄像头变焦倍数，调用 isCameraZoomSupported 确认摄像头是否支持变焦，
   * 调用 getMaxCameraZoom 获取摄像头支持的最大变焦倍数。
   * 调用本方法，设置合适的变焦倍数以放大采集的视频图像。
   */
  Future<void> setCameraZoom(double zoomValue) {
    return bRTCPluginChannel.invokeMethod('setCameraZoom', {
      "zoomValue": zoomValue,
    });
  }

  /**
   * 获取设备摄像头支持的最大变焦倍数
   *
   * @return 设备摄像头支持的最大变焦倍数
   * @discussion 获取设备摄像头支持的最大变焦倍数。
   */
  Future<double?> getMaxCameraZoom() {
    return bRTCPluginChannel.invokeMethod('getMaxCameraZoom');
  }

  /**
   * 摄像头焦距
   *
   * @return 是否支持变焦
   * @discussion 摄像头手动对焦
   */
  Future<bool?> isCameraZoomSupported() {
    return bRTCPluginChannel.invokeMethod('isCameraZoomSupported');
  }

  /**
   * 静音采集，不关闭麦克风
   *
   * @discussion 不关闭麦克风，音频采集
   */
  Future<void> muteMicphone(bool muted) {
    return bRTCPluginChannel.invokeMethod('muteMicphone', {
      "muted": muted,
    });
  }

  /**
   * 停止采集，关闭麦克风
   *
   * @discussion 关闭麦克风，停止音频的采集
   */
  Future<void> enableMicCapture(bool enableMic) {
    return bRTCPluginChannel.invokeMethod('enableMicCapture', {
      "enableMic": enableMic,
    });
  }

  /**
   * 开关扬声器
   *
   * @discussion 听筒与扬声器切换(免提功能)
   */
  Future<void> switchLoundSpeaker() {
    return bRTCPluginChannel.invokeMethod('switchLoundSpeaker');
  }

  /**
   * 预置听筒/扬声器
   *
   * @param isPresetLoudSpeaker true:扬声器   false:听筒    默认听筒
   * @discussion 在initSDKWithAppID之后，loginRoom之前调用，预置听筒/扬声器播放语音
   */
  Future<void> presetLoudSpeaker(bool isPresetLoudSpeaker) {
    return bRTCPluginChannel.invokeMethod('presetLoudSpeaker', {
      "isPresetLoudSpeaker": isPresetLoudSpeaker,
    });
  }

  /**
   * 扬声器是否打开
   */
  Future<bool?> isSpeakerOn() {
    return bRTCPluginChannel.invokeMethod('isSpeakerOn');
  }

  /**
   * 设置本地显示view
   *
   * @param localVideoView 本地显示view,用于显示camera采集的视频数据
   * @discussion 在loginRoom之前调用，loginRoom之后，本地视频数据会显示到 localVideoView,
   * localVideoView的位置大小要与采集的视频大小成比例。
   */
  Future<void> setLocalDisplay(int viewId) {
    if (viewId == null) {
      return bRTCPluginChannel
          .invokeMethod('setLocalDisplay', {"viewId": viewId});
    } else {
      if (Platform.isAndroid) {
        return BRTCVideoViewController(
            BRTCCloudConfig.BRTC_Video_SurfaceView_Channel, viewId)
            .setLocalDisplay();
      } else {
        return BRTCVideoViewController(
            BRTCCloudConfig.BRTC_Video_Local_View_Channel, viewId)
            .setLocalDisplay();
      }
    }
  }

  /**
   * 设置远端显示view
   *
   * @param remoteVideoView 远端画面显示view, 用于显示远端用户传输过来的视频数据
   * @discussion 在loginRoom之前调用，loginRoom之后，远端视频数据会显示到 remoteVideoView，
   * 支持videoView 动态更新与主动释放{@link #removeRemoteDisplay(long)}；
   * 除主动释放外所设置的{@link RTCVideoView} 也会在远端退出房间的{@link #onLeaving()} 回调内或登出房间时自动释放 ；
   * remoteVideoView的大小要与采集的视频大小成比例
   */
  Future<void> setRemoteDisplay(int viewId) {
    if (viewId == null) {
      return bRTCPluginChannel
          .invokeMethod('setRemoteDisplay', {"viewId": viewId});
    } else {
      if (Platform.isAndroid) {
        return BRTCVideoViewController(
            BRTCCloudConfig.BRTC_Video_SurfaceView_Channel, viewId)
            .setRemoteDisplay();
      } else {
        return BRTCVideoViewController(
            BRTCCloudConfig.BRTC_Video_Remote_View_Channel, viewId)
            .setRemoteDisplay();
      }
    }
  }

  Future<void> updateDisplay(int viewId, int userId) {
    if (viewId == null) {
      return bRTCPluginChannel.invokeMethod(
          'updateDisplay', {"viewId": viewId, "userId": userId});
    } else {
      if (Platform.isAndroid) {
        // Android 使用重新绑定
        return BRTCVideoViewController(
            BRTCCloudConfig.BRTC_Video_SurfaceView_Channel, viewId)
            .setRemoteDisplayWithUserId(userId);
      } else {
        // iOS 使用更新绑定
        return BRTCVideoViewController(
            BRTCCloudConfig.BRTC_Video_Remote_View_Channel, viewId)
            .updateDisplay(userId);
      }
    }
  }

  Future<void> setRemoteDisplayWithUserId(int viewId, int userId) {
    if (viewId == null) {
      return bRTCPluginChannel.invokeMethod(
          'setRemoteDisplay', {"viewId": viewId, "userId": userId});
    } else {
      if (Platform.isAndroid) {
        return BRTCVideoViewController(
            BRTCCloudConfig.BRTC_Video_SurfaceView_Channel, viewId)
            .setRemoteDisplayWithUserId(userId);
      } else {
        return BRTCVideoViewController(
            BRTCCloudConfig.BRTC_Video_Remote_View_Channel, viewId)
            .setRemoteDisplayWithUserId(userId);
      }
    }
  }

  /**
   * 移除并释放user所对应的{@link RTCVideoView}，可通过{@link #setRemoteDisplay(RTCVideoView, long)}
   * 接口再次设置RenderView.
   * 若用户不主动调用该接口释放RenderView,则相应的渲染视图将在远端用户退出或本端登出房间时释放.
   *
   * @param userId 远端用户Id
   */
  Future<void> removeRemoteDisplay(int userId) {
    return bRTCPluginChannel.invokeMethod('removeRemoteDisplay', {
      "userId": userId,
    });
  }

  /**
   * 指定远端画面暂停/恢复播放
   *
   * @param stats  true播放 false暂停
   * @param userId 用户userID
   * @discussion 控制指定远端用户画面暂停/恢复播放
   */
  Future<void> setRemoteVideoPlayState(bool stats, int userId) {
    return bRTCPluginChannel.invokeMethod('setRemoteVideoPlayState', {
      "stats": stats,
      "userId": userId,
    });
  }

  // /**
  //  * 设置音频接收samplesReadyCallback
  //  *
  //  * @param samplesReadyCallback 音频接收
  //  * @discussion 在loginRoom之前调用，开启了Mic之后会回调音频数据
  //  */
  // public abstract void setAuidoSamplesReadyCallback(RTCAudioSamples.RTCSamplesReadyCallback samplesReadyCallback);
  //
  // public abstract void setAudioRecordDelegate(RTCAudioSamples.RTCSamplesReadyCallback audioRecordDelegate);
  //
  // public abstract void setRemoteAudioSamplesCallback(RTCAudioSamples.RTCRemoteSamplesReadyCallback callback);
  //
  // public abstract RTCAudioSamples.RTCExternalSamplesReadyCallback getExternalAudioSamplesCallback();
  //
  // public abstract void setMixedAudioSamplesCallback(RTCAudioSamples.RTCMixedSamplesReadyCallback callback);
  //
  // public abstract void setAudioSampleStatusCallback(RTCAudioSamples.RTCSampleStatusCallback sampleStatusCallback);
  //
  // // 开启cfg.DisableBuiltInAEC 内部回音消除算法后，回调回音消除处理后数据
  // public abstract void setAudioAecSamplesReadyCallback(RTCAudioSamples.RTCSamplesReadyCallback samplesReadyCallback);

  // /**
  //  * 查询房间用户信息
  //  *
  //  * @return 用户信息列表
  //  * @discussion 获取房间中所有参与者的列表
  //  */
  // public abstract UserList queryUserListOfRoom();
  //
  // public abstract RtcRoomUserInfo[] getUserListOfRoom();
  //
  // /**
  //  * 查询RTC引擎统计信息
  //  *
  //  * @return NSArray* rtc engine状态统计信息
  //  * @discussion 用于获取rtc engine 的一些运行状态信息，如cpu, video codec, fps等信息
  //  */
  // public abstract HUDStatistics queryEngineStatisticsInfo(long userId);

  // /**
  //  * 为指定用户设置外部视频渲染器,外部采集模式若不设置外部渲染器则使用默认外部渲染器 {@link RTCVideoExternalRenderImp}
  //  *
  //  * @param userId 用户id
  //  * @param render 外部视频渲染器
  //  */
  // public abstract void addExternalRenderer(long userId, RTCVideoExternalRender render);
  //
  // /**
  //  * 移除指定用户的外部渲染器
  //  *
  //  * @param userId
  //  */
  // public abstract void removeExternalRenderer(long userId);

  // /**
  //  * 设置外部渲染Surface
  //  * Note 该接口需在主线程调用
  //  *
  //  * @param userId        远端用户ID
  //  * @param remoteSurface 远端用户对应的渲染surface
  //  */
  // public abstract void setExternalSurface(long userId, Surface remoteSurface);
  //
  // /**
  //  * 外部surface 尺寸变更
  //  */
  // public abstract void changeSurfaceSize(long userId, int width, int height);
  //
  // /**
  //  * 销毁指定用户对应的surface 及 外部渲染器
  //  */
  // public abstract void destroyExternalSurface(long userId, Surface remoteSurface);

  Future<bool?> isPeerConnectionFactoryReady() {
    return bRTCPluginChannel.invokeMethod('isPeerConnectionFactoryReady');
  }

  Future<void> setMediaServerURL(String MediaServerURL, String port) {
    return bRTCPluginChannel.invokeMethod(
        'setMediaServerURL', {"MediaServerURL": MediaServerURL, "port": port});
  }

  Future<void> sendData(String data) {
    return bRTCPluginChannel.invokeMethod('sendData', {
      "data": data,
    });
  }

  Future<void> sendMessageToUser(String msg, int userId) {
    return bRTCPluginChannel.invokeMethod('sendMessageToUser', {
      "msg": msg,
      "userId": userId,
    });
  }

  Future<void> setUserAttribute(String attribute) {
    return bRTCPluginChannel.invokeMethod('setUserAttribute', {
      "attribute": attribute,
    });
  }

  Future<void> getUserAttribute(String userId) {
    return bRTCPluginChannel.invokeMethod('getUserAttribute', {
      "userId": userId,
    });
  }

  // enable视频外部采集接口
  Future<void> enableExternalVideoCapturer(bool isEnable) {
    return bRTCPluginChannel.invokeMethod('enableExternalVideoCapturer', {
      "isEnable": isEnable,
    });
  }

  // enable音频外部采集
  Future<void> enableExternalAudioRecord(bool isEnable) {
    return bRTCPluginChannel.invokeMethod('enableExternalAudioRecord', {
      "isEnable": isEnable,
    });
  }

  Future<bool?> isExternalAudioRecord() {
    return bRTCPluginChannel.invokeMethod('isExternalAudioRecord');
  }

  // 使能音频混流
  Future<void> enableAudioMix(bool isEnable) {
    return bRTCPluginChannel.invokeMethod('enableAudioMix', {
      "isEnable": isEnable,
    });
  }

  /**
   * 是否开启音频自动增益
   *
   * @param isAgc true:开启 false:关闭  默认 true
   * @discussion 是否开启音频自动增益
   */
  Future<void> enableAgc(bool isAgc) {
    return bRTCPluginChannel.invokeMethod('enableAgc', {
      "isAgc": isAgc,
    });
  }

  /**
   * 是否开启音频噪声抑制
   *
   * @param isAns true:开启 false:关闭  默认 true
   * @discussion 是否开启音频噪声抑制
   */
  Future<void> enableAns(bool isAns) {
    return bRTCPluginChannel.invokeMethod('enableAns', {
      "isAns": isAns,
    });
  }

  /**
   * 是否开启webrtc aec
   *
   * @param isAEc true:开启 false:关闭  默认 true
   * @discussion 是否开启webrtc 回声消除
   */
  Future<void> enableAec(bool isAEc) {
    return bRTCPluginChannel.invokeMethod('enableAec', {
      "isAEc": isAEc,
    });
  }

  /**
   * 是否开启百度声音增益
   *
   * @param enableBdAGC 是否开启百度音频增益
   */
  Future<void> enableBdAGC(bool enableBdAGC) {
    return bRTCPluginChannel.invokeMethod('enableBdAGC', {
      "enableBdAGC": enableBdAGC,
    });
  }

  /**
   * 是否开启百度回声消除
   *
   * @param enableBdAEC 是否开启百度回声消除
   */
  Future<void> enableBdAEC(bool enableBdAEC) {
    return bRTCPluginChannel.invokeMethod('enableBdAEC', {
      "enableBdAEC": enableBdAEC,
    });
  }

  /**
   * 是否开启百度降噪
   *
   * @param enableBdANS 是否开启百度噪声抑制
   */
  Future<void> enableBdANS(bool enableBdANS) {
    return bRTCPluginChannel.invokeMethod('enableBdANS', {
      "enableBdANS": enableBdANS,
    });
  }

  /**
   * 设置声音输出方式
   *
   * @param soundMod 可选值：speaker（扬声器-0）或 ear（听筒-1)
   * @discussion 设置声音输出方式
   */
  Future<void> setSoundMod(int soundMod) {
    return bRTCPluginChannel.invokeMethod('setSoundMod', {
      "soundMod": soundMod,
    });
  }

  /**
   * 禁音声音输出
   *
   * @param muted 设置是否禁音
   * @discussion 禁音声音输出
   */
  Future<void> muteSpeaker(bool muted) {
    return bRTCPluginChannel.invokeMethod('muteSpeaker', {
      "muted": muted,
    });
  }

  /**
   * 启动跨房间连麦
   *
   * @param destRoomName 目标房间
   * @param userId       加入目标房间时使用的userId，必须在加入房间中是唯一的
   * @param token        app server 派发的token字符串
   * @discussion 启动跨房间连麦
   */
  Future<void> startRoomMediaRelay(String destRoomName, int userId,
      String token) {
    return bRTCPluginChannel.invokeMethod('startRoomMediaRelay', {
      "destRoomName": destRoomName,
      "userId": userId,
      "token": token,
    });
  }

  /**
   * 停止跨房间连麦
   *
   * @param destRoomName 目标房间
   * @param userId       加入目标房间时使用的userId，必须在加入房间中是唯一的
   * @discussion 停止跨房间连麦
   */
  Future<void> stopRoomMediaRelay(String destRoomName, int userId) {
    return bRTCPluginChannel.invokeMethod('stopRoomMediaRelay', {
      "destRoomName": destRoomName,
      "userId": userId,
    });
  }

  /**
   * 停止所有跨房间连麦
   *
   * @discussion 停止所有启动的跨房间连麦
   */
  Future<void> stopRoomMediaRelayAll() {
    return bRTCPluginChannel.invokeMethod('stopRoomMediaRelay');
  }

  /**
   * 设置远端用户播放音量大小
   *
   * @param userId 远端用户userId
   * @param volume 设置的音量范围 [0,100]
   * @discussion 停止所有启动的跨房间连麦
   */
  Future<void> setUserPlaybackVolume(int userId, int volume) {
    return bRTCPluginChannel.invokeMethod('setUserPlaybackVolume', {
      "userId": userId,
      "volume": volume,
    });
  }

  /**
   * 设置RTC 房间模式类型
   * （大房间模式、普通模式）
   *
   * @param roomMode BdRtcRoomMode
   */
  Future<void> setRoomMode(int roomMode) {
    return bRTCPluginChannel.invokeMethod('setRoomMode', {
      "roomMode": roomMode,
    });
  }
}
