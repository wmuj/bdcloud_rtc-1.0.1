// baidu rtc config params
class BRTCCloudConfig {
  static final String BRTC_SDK_VERSION = "2.2.0";

  // Platformview Use `SurfaceView` for Android video rendering
  static final String BRTC_Video_SurfaceView_Channel =
      'BRTCVideoSurfaceViewChannel';

  static final String BRTC_Video_Local_View_Channel =
      "BRTCVideoLocalViewChannel";
  static final String BRTC_Video_Remote_View_Channel =
      "BRTCVideoRemoteViewChannel";

  // Texture rendering. MacOS and Windows only support this kind of rendering
  static final String BRTC_VideoView_Texture = 'Texture';
}

class BRtcEvents {
  /**
   * setup / attach 信令返回成功，表示加入房间成功
   */
  static const int BRTC_ROOM_EVENT_LOGIN_OK = 100;

  /**
   * websocket 连接超时
   */
  static const int BRTC_ROOM_EVENT_LOGIN_TIMEOUT = 101;

  /**
   * websocket onFailure 错误，建议退出重连
   */
  static const int BRTC_ROOM_EVENT_LOGIN_ERROR = 102;

  /**
   * websocket onFailure 错误，建议退出重连
   */
  static const int BRTC_ROOM_EVENT_WS_CONNECTION_ERROR = 103;

  /**
   * 信令用户加入
   */
  static const int BRTC_ROOM_EVENT_REMOTE_COMING = 104;

  /**
   * 信令用户离开
   */
  static const int BRTC_ROOM_EVENT_REMOTE_LEAVING = 105;

  /**
   * 远端视频到达
   */
  static const int BRTC_ROOM_EVENT_REMOTE_RENDERING = 106;

  /**
   * 远端视频离开
   */
  static const int BRTC_ROOM_EVENT_REMOTE_GONE = 107;

  /**
   * 远端音频流到达，和信令用户加入对应
   */
  static const int BRTC_ROOM_EVENT_REMOTE_AUDIO_ARRIVED = 108;

  /**
   * 信令 远端音频流离开
   */
  static const int BRTC_ROOM_EVENT_REMOTE_AUDIO_REMOVED = 109;

  /**
   * 房间被解散信令回调
   */
  static const int BRTC_ROOM_EVENTS_DISBAND_ROOM = 112;

  /**
   * 被禁言用户信令回调
   */
  static const int BRTC_ROOM_EVENTS_SOMEBODY_SHUTUPED = 113;

  /**
   * 解禁用户 信令回调
   */
  static const int BRTC_ROOM_EVENTS_SOMEBODY_DISSHUTUPED = 114;

  /**
   * 错误用户被踢 / 收到被踢的人信令回调
   */
  static const int BRTC_ROOM_EVENTS_SOMEBODY_KICKOFFED = 115;

  /**
   * 动态转推 信令成功回调事件
   */
  static const int BRTC_ROOM_EVENTS_LIVE_PUBLISH_SUCCESS = 116;

  /**
   * 动态转推信令失败回调事件
   */
  static const int BRTC_ROOM_EVENTS_LIVE_PUBLISH_FAIL = 117;

  /**
   * 动态转推中断 信令事件
   */
  static const int BRTC_ROOM_EVENTS_LIVE_INTRERRUPT = 118;

  static const int BRTC_ROOM_EVENTS_START_MEDIA_RELAY_SUCCESS = 119;
  static const int BRTC_ROOM_EVENTS_START_MEDIA_RELAY_FAIL = 120;
  static const int BRTC_ROOM_EVENTS_STOP_MEDIA_RELAY_SUCCESS = 121;
  static const int BRTC_ROOM_EVENTS_STOP_MEDIA_RELAY_FAIL = 122;

  static const int BRTC_ROOM_EVENT_AVAILABLE_SEND_BITRATE = 200;

  /**
   * data is lost * 1000 / send packet
   */
  static const int BRTC_ROOM_EVENT_AVAILABLE_SEND_PACKET_LOSS = 201;
  static const int BRTC_ROOM_EVENT_STATS_UPDATED = 202;

  static const int BRTC_ROOM_EVENT_ON_USER_JOINED_ROOM = 300;
  static const int BRTC_ROOM_EVENT_ON_USER_LEAVING_ROOM = 301;
  static const int BRTC_ROOM_EVENT_ON_USER_MESSAGE = 302;
  static const int BRTC_ROOM_EVENT_ON_USER_ATTRIBUTE = 303;

  /**
   * .so later downloading and loading error codes.
   */
  static const int BRTC_ROOM_SO_LATER_DOWNLOADING_FAIL = 400;
  static const int BRTC_ROOM_SO_LATER_LOADING_FAIL = 401;
  static const int BRTC_ROOM_USERID_ALREADY_EXIST_ERROR = 436;
  static const int BRTC_ROOM_SERVER_KEEPALIVE_TIMEOUT_ERROR = 402;

  /**
   * signal message error
   */
  static const int BRTC_ROOM_SERVER_SIGNAL_ERROR = 403;

  static const int BRTC_ROOM_SIGNAL_SENT_TIMEOUT_ERROR = 404;

  /**
   * 人数达到上限/订阅者人数上限，业务处理
   */
  static const int BRTC_ROOM_EVENTS_EXCEED_SUBSCRIBERS_LIMIT_ERROR = 449;

  /**
   * 发布者人数上限，业务处理
   */
  static const int BRTC_ROOM_EVENTS_EXCEED_PUBLISHERS_LIMIT_ERROR = 450;

  /**
   * 参数错误，业务自己处理
   */
  static const int BRTC_ROOM_EVENTS_PUBLISHER_PARAMS_INCORRECT_ERROR = 451;

  /**
   * 用户不存在，业务需要重连，整个重连
   */
  static const int BRTC_ROOM_EVENTS_PUBLISHER_USER_NOT_EXISTS_ERROR = 452;
  static const int BRTC_ROOM_EVENTS_SUBSCRIBER_USER_NOT_EXISTS_ERROR = 454;

  /**
   * 重复推流，上报业务无需处理
   */
  static const int BRTC_ROOM_EVENTS_PUBLISHER_REPEAT_PUBLISH_ERROR = 453;
  static const int BRTC_ROOM_EVENTS_SUBSCRIBER_PARAMS_INCORRECT_ERROR = 455;
  static const int BRTC_ROOM_EVENTS_REPEAT_SUBSCRIBE_ERROR = 456;

  static const int BRTC_ROOM_EVENTS_UNSUBSCRIBE_USER_NOT_EXISTS_ERROR = 457;
  static const int BRTC_ROOM_EVENTS_UNSUBSCRIBE_PARAMS_INCORRECT_ERROR = 458;
  static const int BRTC_ROOM_EVENTS_UNSUBSCRIBE_USER_NOT_SUBSCRIBED_ERROR = 459;

  /**
   * 用户状态错误，业务处理，需重新订阅
   */
  static const int BRTC_ROOM_EVENTS_SUBSCRIBER_USER_STATE_ERROR = 460;
  static const int BRTC_ROOM_EVENTS_UNPUBLISH_USER_NOT_EXISTS_ERROR = 461;

  /**
   * video dimension
   */
  static const int BRTC_ROOM_EVENT_REMOTE_VIDEO_SIZE_CHANGE = 500;

// external renderer error
// surface has be created by existed user
  static const int BRTC_ROOM_SET_EXTERNAL_SURFACE_ERROR = 600;

  static const int BRTC_ROOM_PEER_CONNECTION_ERROR = 10000;
  static const int BRTC_ROOM_CONNECTION_CLOSED = 20000;
  static const int BRTC_ROOM_SUBSCRIBE_USER_STREAM_LEAVE = 30000;
  static const int BRTC_ROOM_CAPTURE_AUDIO_ERROR = 40000;

  // 远端用渲染事件
  static const int BRTC_ROOM_REMOTE_USER_RENDER = 50000;

  /**
   * webrtcup 信令
   */
  static const int BRTC_STATE_STREAM_UP = 2000;

  /**
   * media 信令
   */
  static const int BRTC_STATE_SENDING_MEDIA_OK = 2001;

  /**
   * media 信令失败
   */
  static const int BRTC_STATE_SENDING_MEDIA_FAILED = 2002;

  /**
   * ice fail / hangup 信令
   */
  static const int BRTC_STATE_STREAM_DOWN = 2003;

  /**
   * ice connnected
   */
  static const int BRTC_STATE_ICE_CONNECTED = 2004;

  /**
   * ice dis connnected
   */
  static const int BRTC_STATE_ICE_DISCONNECTED = 2005;

  /**
   * 退出房间，关闭stream
   */
  static const int BRTC_STATE_STREAM_CLOSED = 2008;

  static const int BRTC_STATE_PUBLISHER_STREAM_DOWN = 2006;
  static const int BRTC_STATE_SUBSCRIBER_STREAM_DOWN = 2007;

  static const int BRTC_STATE_STREAM_SLOW_LINK_LEVEL0 = 2100;
  static const int BRTC_STATE_STREAM_SLOW_LINK_LEVEL1 = 2101;
  static const int BRTC_STATE_STREAM_SLOW_LINK_LEVEL2 = 2102;
  static const int BRTC_STATE_STREAM_SLOW_LINK_LEVEL3 = 2103;
  static const int BRTC_STATE_STREAM_SLOW_LINK_LEVEL4 = 2104;
  static const int BRTC_STATE_STREAM_SLOW_LINK_LEVEL5 = 2105;
  static const int BRTC_STATE_STREAM_SLOW_LINK_LEVEL6 = 2106;
  static const int BRTC_STATE_STREAM_SLOW_LINK_LEVEL7 = 2107;
  static const int BRTC_STATE_STREAM_SLOW_LINK_LEVEL8 = 2108;
  static const int BRTC_STATE_STREAM_SLOW_LINK_LEVEL9 = 2109;

}

/**
 * 初始化参数
 */
class BRTCInitParams {
  String appId;

  String token;

  String cpuType;

  bool isEnableSoLaterLoad;

  BRTCInitParams({this.appId = "",
    this.token = "000000",
    this.cpuType = "",
    this.isEnableSoLaterLoad = false});

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['appId'] = this.appId;
    data['token'] = this.token;
    data['cpuType'] = this.cpuType;
    data['isEnableSoLaterLoad'] = this.isEnableSoLaterLoad;
    return data;
  }
}

/**
 * 登录参数
 */
class BRTCLoginParams {
  String userId;

  String roomId;

  String displayName = "";

  bool isCompulsive = false;

  BRTCLoginParams({
    this.userId = "",
    this.roomId = "",
    this.displayName = "",
    this.isCompulsive = false,
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userId'] = this.userId;
    data['roomId'] = this.roomId;
    data['displayName'] = this.displayName;
    data['isCompulsive'] = this.isCompulsive;
    return data;
  }
}

class BRTCCommonParam {
  bool autoPublish = true;
  bool autoSubscribe = true;

  bool hasVideo = true;
  bool hasAudio = true;
  bool hasScreen = false;
  bool hasData = false;
  String videoCodec = "h264";
  String audioCodec = "opus";
  int audioFrequency = 48000;
  int outputAudioChannel = 1;
  int inputAudioChannel = 1;
  String videoResolution = "640x480";
  int videoWidth = 640;
  int videoHeight = 480;
  int videoFps = 20;
  int videoMaxkbps = 1000;
  int videoMinkbps = 10;
  int audioMaxkbps = -1;

  int audioBitrateMode = 0;
  int transportAudioChannel = 0;
  int audioSource = 7;
  int audioBufferPackets = 50;
  int audioCodecComplex = -1;
  int audioPlayoutDelay = -1;
  int connectionTimeoutMs = 5000;
  int readTimeoutMs = 5000;
  int audioContentType = 1;
  int videoRenderMode = 0;
  bool micPhoneMuted = false;
  bool cameraMuted = false;
  bool enableFixedResolution = false;
  bool enableRequiredResolutionAligment32 = false;
  bool disableExtraCamera = true;
  bool enableHighProfile = false;

  bool enableHisiH264HW = true;
  bool enableMTKH264Decode = true;
  bool enableAacCodec = false;
  bool enableJitterRetransmission = false;
  String mediaServerIP = "";

  String kcpServerDomain = "";
  String kcpSignalServerDomain = "";

  int encodeBitrateMode = 2;
  bool enableAudioLevel = true;
  int audioLevelTopCount = 3;
  bool enableMultistream = true;
  bool forceSoftwareEncoder = false;
  bool forceSoftwareDecoder = false;
  bool enableLowLatencyMode = false;
  bool disableDropFrame = false;
  int weakNetworkPolicy = 0;
  bool enableReportAudioLevel = true;
  bool videoCodecHwAcceleration = true;
  // 是否禁用蓝牙sco
  bool disableBluetoothSocMode = false;
  // only iOS use
  bool isMultiPlayerModel = true;

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['autoPublish'] = this.autoPublish;
    data['autoSubscribe'] = this.autoSubscribe;
    data['enableMultistream'] = this.enableMultistream;
    data['hasVideo'] = this.hasVideo;
    data['hasAudio'] = this.hasAudio;
    data['hasScreen'] = this.hasScreen;
    data['hasData'] = this.hasData;
    data['videoCodec'] = this.videoCodec;
    data['audioCodec'] = this.audioCodec;
    data['audioFrequency'] = this.audioFrequency;
    data['outputAudioChannel'] = this.outputAudioChannel;
    data['inputAudioChannel'] = this.inputAudioChannel;
    data['videoResolution'] = this.videoResolution;
    data['videoWidth'] = this.videoWidth;
    data['videoHeight'] = this.videoHeight;
    data['videoFps'] = this.videoFps;
    data['videoMaxkbps'] = this.videoMaxkbps;
    data['videoMinkbps'] = this.videoMinkbps;
    data['audioMaxkbps'] = this.audioMaxkbps;

    data['audioBitrateMode'] = this.audioBitrateMode;
    data['transportAudioChannel'] = this.transportAudioChannel;
    data['audioSource'] = this.audioSource;
    data['audioBufferPackets'] = this.audioBufferPackets;
    data['audioCodecComplex'] = this.audioCodecComplex;
    data['audioPlayoutDelay'] = this.audioPlayoutDelay;
    data['connectionTimeoutMs'] = this.connectionTimeoutMs;
    data['readTimeoutMs'] = this.readTimeoutMs;
    data['audioContentType'] = this.audioContentType;
    data['videoRenderMode'] = this.videoRenderMode;
    data['micPhoneMuted'] = this.micPhoneMuted;
    data['cameraMuted'] = this.cameraMuted;
    data['enableFixedResolution'] = this.enableFixedResolution;
    data['enableRequiredResolutionAligment32'] =
        this.enableRequiredResolutionAligment32;
    data['disableExtraCamera'] = this.disableExtraCamera;
    data['enableHighProfile'] = this.enableHighProfile;

    data['enableHisiH264HW'] = this.enableHisiH264HW;
    data['enableMTKH264Decode'] = this.enableMTKH264Decode;
    data['enableAacCodec'] = this.enableAacCodec;
    data['enableJitterRetransmission'] = this.enableJitterRetransmission;
    data['mediaServerIP'] = this.mediaServerIP;

    data['kcpServerDomain'] = this.kcpServerDomain;
    data['kcpSignalServerDomain'] = this.kcpSignalServerDomain;

    data['encodeBitrateMode'] = this.encodeBitrateMode;
    data['enableAudioLevel'] = this.enableAudioLevel;
    data['audioLevelTopCount'] = this.audioLevelTopCount;
    data['enableMultistream'] = this.enableMultistream;
    data['forceSoftwareEncoder'] = this.forceSoftwareEncoder;
    data['forceSoftwareDecoder'] = this.forceSoftwareDecoder;
    data['enableLowLatencyMode'] = this.enableLowLatencyMode;
    data['disableDropFrame'] = this.disableDropFrame;
    data['weakNetworkPolicy'] = this.weakNetworkPolicy;
    data['enableReportAudioLevel'] = this.enableReportAudioLevel;
    data['videoCodecHwAcceleration'] = this.videoCodecHwAcceleration;
    data['disableBluetoothSocMode'] = this.disableBluetoothSocMode;
    data['isMultiPlayerModel'] = this.isMultiPlayerModel;
    return data;
  }
}

// Parameters of video rendering
class BRTCVideoParams {
  int x;
  int y;
  String? userId;

  // Whether it is the front camera
  bool? isFront;

  // Whether it is the local view
  bool isLocal;

  // video width
  int width;

  // video height
  int height;

  // view id
  int viewId;

  BRTCVideoParams({
    required this.x,
    required this.y,
    this.userId,
    this.isFront,
    required this.isLocal,
    required this.width,
    required this.height,
    this.viewId = 0,
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userId'] = this.userId;
    data['isFront'] = this.isFront;
    data['isLocal'] = this.isLocal;
    data['width'] = this.width;
    data['height'] = this.height;
    data['viewId'] = this.viewId;
    return data;
  }
}
