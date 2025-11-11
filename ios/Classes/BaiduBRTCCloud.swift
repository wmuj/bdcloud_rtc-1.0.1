import Flutter
import UIKit

public class BaiduBRTCCloud: NSObject, FlutterPlugin {
    
    private static let PLUGIN_METHOD_CHANNEL_BRTCCLOUD = "BRTCCloudChannel"
    
    private var channel: FlutterMethodChannel?
    private var registrar: FlutterPluginRegistrar?
    
    
    private var baiduRtcRoom: BaiduRtcRoomApi?
    private var bRtcCallback: BRTCRoomCallback?
    
    private static var instance: BaiduBRTCCloud?
    
    override init() {
        super.init()
    }
    
    public func detachFromEngine(for registrar: FlutterPluginRegistrar) {
        print("[Swift] BaiduBRTCCloud detachFromEngine")
    }
   
    public static func register(with registrar: FlutterPluginRegistrar) {
        let channel = FlutterMethodChannel(name: PLUGIN_METHOD_CHANNEL_BRTCCLOUD,
                                           binaryMessenger: registrar.messenger())
        instance = BaiduBRTCCloud()
        
        instance!.channel = channel
        instance!.registrar = registrar
        
        weak var weakDelegate = instance!
        weak var weakChannle = channel
        registrar.addMethodCallDelegate(weakDelegate!, channel: weakChannle!)
        
        // 注册local界面
        var localFactory: BRTCVideoPlatformViewFactory
        localFactory = BRTCVideoPlatformViewFactory(message: registrar.messenger(), type: "local")
        weak var localF = localFactory
        registrar.register(localF!, withId: BRTCVideoPlatformViewFactory.BRTC_VIDEO_LOCAL_VIEW_CHANNEL)
        
        // 注册remote
        var remoteFactory: BRTCVideoPlatformViewFactory
        remoteFactory = BRTCVideoPlatformViewFactory(message: registrar.messenger(), type: "remote")
        weak var remoteF = remoteFactory
        registrar.register(remoteF!, withId: BRTCVideoPlatformViewFactory.BRTC_VIDEO_REMOTE_VIEW_CHANNEL)
    }
    
    public static func getRtcRoomApi() -> BaiduRtcRoomApi {
        return instance!.baiduRtcRoom!
    }
    
    public static func getVersion() -> (String) {
        return BaiduRtcRoomApi.version()
    }
    
    public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        defer {
            CommonUtils.logFlutterMethodCall(call)
        }
        switch call.method {
        case "initWithAppID":
            self.initWithAppID(call: call, result: result)
        case "destroyInstance":
            self.destroyInstance(call: call, result: result)
        case "setParamSettings":
            self.setParamSettings(call: call, result: result)
        case "loginRtcRoom":
            self.loginRtcRoom(call: call, result: result)
        case "logoutRtcRoom":
            self.logoutRtcRoom(call: call, result: result)
        case "setVerbose":
            self.setVerbose(call: call, result: result)
        case "enableStatsToServer":
            self.enableStatsToServer(call: call, result: result)
        case "enableErrorInfoToServer":
            self.enableErrorInfoToServer(call: call, result: result)
        case "setRecording":
            self.setRecording(call: call, result: result)
        case "startPublish":
            self.startPublish(call: call, result: result)
        case "stopPublish":
            self.stopPublish(call: call, result: result)
        case "subscribeStreaming":
            self.subscribeStreaming(call: call, result: result)
        case "subscribeStreamingWithViewId":
            self.subscribeStreamingWithViewId(call: call, result: result)
        case "stopSubscribeStreaming":
            self.stopSubscribeStreaming(call: call, result: result)
        case "kickOffUserWithId":
            self.kickOffUserWithId(call: call, result: result)
        case "shutUpUserWithId":
            self.shutUpUserWithId(call: call, result: result)
        case "unShutUpUserWithId":
            self.unShutUpUserWithId(call: call, result: result)
        case "disbandRoom":
            self.disbandRoom(call: call, result: result)
        case "startPreview":
            self.startPreview(call: call, result: result)
        case "stopPreview":
            self.stopPreview(call: call, result: result)
        case "setCameraID":
            self.setCameraID(call: call, result: result)
        case "switchCamera":
            self.switchCamera(call: call, result: result)
        case "muteCamera":
            self.muteCamera(call: call, result: result)
        case "cameraFocusWithPolet":
            self.cameraFocusWithPoint(call: call, result: result)
        case "isFocusSupported":
            self.isFocusSupported(call: call, result: result)
        case "setCameraZoom":
            self.setCameraZoom(call: call, result: result)
        case "getMaxCameraZoom":
            self.getMaxCameraZoom(call: call, result: result)
        case "isCameraZoomSupported":
            self.isCameraZoomSupported(call: call, result: result)
        case "muteMicphone":
            self.muteMicphone(call: call, result: result)
        case "enableMicCapture":
            self.enableMicCapture(call: call, result: result)
        case "switchLoundSpeaker":
            self.switchLoundSpeaker(call: call, result: result)
        case "presetLoudSpeaker":
            self.presetLoudSpeaker(call: call, result: result)
        case "isSpeakerOn":
            self.isSpeakerOn(call: call, result: result)
        case "setLocalDisplay":
            self.setLocalDisplay(call: call, result: result)
        case "setRemoteDisplay":
            self.setRemoteDisplay(call: call, result: result)
        case "setRemoteVideoPlayState":
            self.setRemoteVideoPlayState(call: call, result: result)
        case "removeRemoteDisplay":
            self.removeRemoteDisplay(call: call, result: result)
        case "isPeerConnectionFactoryReady":
            self.isPeerConnectionFactoryReady(call: call, result: result)
        case "setMediaServerURL":
            self.setMediaServerURL(call: call, result: result)
        case "sendData":
            self.sendData(call: call, result: result)
        case "sendMessageToUser":
            self.sendMessageToUser(call: call, result: result)
        case "setUserAttribute":
            self.setUserAttribute(call: call, result: result)
        case "getUserAttribute":
            self.getUserAttribute(call: call, result: result)
        case "enableExternalVideoCapturer":
            self.enableExternalVideoCapturer(call: call, result: result)
        case "enableExternalAudioRecord":
            self.enableExternalAudioRecord(call: call, result: result)
        case "isExternalAudioRecord":
            self.isExternalAudioRecord(call: call, result: result)
        case "enableAudioMix":
            self.enableAudioMix(call: call, result: result)
        case "enableAgc":
            self.enableAgc(call: call, result: result)
        case "enableAec":
            self.enableAec(call: call, result: result)
        case "enableAns":
            self.enableAns(call: call, result: result)
        case "enableBdAGC":
            self.enableBdAGC(call: call, result: result)
        case "enableBdAEC":
            self.enableBdAEC(call: call, result: result)
        case "enableBdANS":
            self.enableBdANS(call: call, result: result)
        case "setSoundMod":
            self.setSoundMod(call: call, result: result)
        case "muteSpeaker":
            self.muteSpeaker(call: call, result: result)
        case "startRoomMediaRelay":
            self.startRoomMediaRelay(call: call, result: result)
        case "stopRoomMediaRelay":
            self.stopRoomMediaRelay(call: call, result: result)
        case "stopRoomMediaRelayAll":
            self.stopRoomMediaRelayAll(call: call, result: result)
        case "setUserPlaybackVolume":
            self.setUserPlaybackVolume(call: call, result: result)
        case "setRoomMode":
            self.setRoomMode(call: call, result: result)
        default:
            CommonUtils.logError(call: call, errCode: -1, errMsg: "method not Implemented")
            result(FlutterMethodNotImplemented)
        }
        result("iOS " + UIDevice.current.systemVersion)
    }
    
    /**
     * 初始化
     */
    private func initWithAppID(call: FlutterMethodCall, result: @escaping FlutterResult) {
        if let appId = CommonUtils.getParamByKey(call: call, result: result, param: "appId") as? String,
           let token = CommonUtils.getParamByKey(call: call, result: result, param: "token") as? String {
            
            bRtcCallback = BRTCRoomCallback.init(channel: channel!)
            baiduRtcRoom = BaiduRtcRoomApi.init(sdkWithAppID: appId, tokenStr: token, delegate: bRtcCallback)

            result(nil)
        }
    }
    
    /**
     * 销毁
     */
    private func destroyInstance(call: FlutterMethodCall, result: @escaping FlutterResult) {
//        baiduRtcRoom!.enableLocalAudio(true)
//        localFactory!.delete()
//        remoteFactory!.delete()
        baiduRtcRoom = nil
//        localFactory = nil
//        remoteFactory = nil
        bRtcCallback = nil
//        testA = nil
        result(nil)
    }
    
    private func setBaiduRtcAppID(call: FlutterMethodCall, result: @escaping FlutterResult) {
        if let appId = CommonUtils.getParamByKey(call: call, result: result, param: "appId") as? String,
           let tokenStr = CommonUtils.getParamByKey(call: call, result: result, param: "tokenStr") as? String {
            // BaiduRtcRoomApi.setBaiduRtcAppID(appId, andToken: tokenStr)
        }
    }
    
    /**
     设置参数
     */
    private func setParamSettings(call: FlutterMethodCall, result: @escaping FlutterResult) {
        let param = JsonUtil.getDictionaryFromJSONString(jsonString: (CommonUtils.getParamByKey(call: call, result: result, param: "configParams") as? String)!)
        
        if let autoPublish = param["autoPublish"] as? Bool,
           let autoSubscribe = param["autoSubscribe"] as? Bool,
           let enableMultistream = param["enableMultistream"] as? Bool,
           let videoMaxkbps = param["videoMaxkbps"] as? Int,
           let videoMinkbps = param["videoMinkbps"] as? Int,
           let videoFps = param["videoFps"] as? Int,
           let audioFrequency = param["audioFrequency"] as? Int,
           let enableJitterRetransmission = param["enableJitterRetransmission"] as? Bool,
           let enableFixedResolution = param["enableFixedResolution"] as? Bool,
           let inputAudioChannel = param["inputAudioChannel"] as? Int,
           let hasVideo = param["hasVideo"] as? Bool,
           let hasAudio = param["hasAudio"] as? Bool,
           let videoWidth = param["videoWidth"] as? Int,
           let videoHeight = param["videoHeight"] as? Int,
           let videoCodec = param["videoCodec"] as? String,
           let audioMaxkbps = param["audioMaxkbps"] as? Int,
           let audioBitrateMode = param["audioBitrateMode"] as? Int,
           let transportAudioChannel = param["transportAudioChannel"] as? Int,
           let audioCodecComplex = param["audioCodecComplex"] as? Int,
           let audioPlayoutDelay = param["audioPlayoutDelay"] as? Int,
           let videoRenderMode = param["videoRenderMode"] as? Int,
           let enableHighProfile = param["enableHighProfile"] as? Bool,
           // iOS SDK V2.13.0 unsupport
           let mediaServerIP = param["mediaServerIP"] as? String,
           let enableAudioLevel = param["enableAudioLevel"] as? Bool,
           let audioLevelTopCount = param["audioLevelTopCount"] as? Int,
           let enableReportAudioLevel = param["enableReportAudioLevel"] as? Bool,
           let isMultiPlayerModel = param["isMultiPlayerModel"] as? Bool {
            
            let rtcParams = RtcParameterSettings()
            rtcParams.isAutoPublish = autoPublish
            rtcParams.isAutoSubscribe = autoSubscribe
            
            rtcParams.enableMultiStream = enableMultistream
            rtcParams.hasVideo = hasVideo
            rtcParams.hasAudio = hasAudio
            rtcParams.signalChannelMode = RtcSignalChannelMode.RTC_SIGNAL_CHANNEL_MODE_TCP
            
            // iOS SDK V2.13.0 must set, unset cannot pull stream
            rtcParams.hasRemoteVideo = autoSubscribe
            rtcParams.hasRemoteAudio = autoSubscribe
            
            
            let rtcVideoCaptureParams = RtcVideoBaseParams()
            rtcVideoCaptureParams.videoWidth = Int32(videoWidth)
            rtcVideoCaptureParams.videoHeight = Int32(videoHeight)
            rtcVideoCaptureParams.videoFps = Int32(videoFps)
            rtcParams.videoCaptureParams = rtcVideoCaptureParams
            
            var rtcVideoEncodeParams = Dictionary<RtcMediaTarget, RtcVideoEncodeParams>()
            let encodeParams = RtcVideoEncodeParams()
            
            switch videoCodec {
            case "h264":
                encodeParams.videoCodecType = RtcVideoEncodeType.RTC_VIDEO_ENCODE_TYPE_H264
            case "h263":
                encodeParams.videoCodecType = RtcVideoEncodeType.RTC_VIDEO_ENCODE_TYPE_H263
            case "vp8":
                encodeParams.videoCodecType = RtcVideoEncodeType.RTC_VIDEO_ENCODE_TYPE_VP8
            case "vp9":
                encodeParams.videoCodecType = RtcVideoEncodeType.RTC_VIDEO_ENCODE_TYPE_VP9
            case "h265":
                encodeParams.videoCodecType = RtcVideoEncodeType.RTC_VIDEO_ENCODE_TYPE_HEVC
            case "other":
                encodeParams.videoCodecType = RtcVideoEncodeType.RTC_VIDEO_ENCODE_TYPE_OTHER
            default:
                encodeParams.videoCodecType = RtcVideoEncodeType.RTC_VIDEO_ENCODE_TYPE_H264
            }
            
            encodeParams.videoBitrate = Int32(videoFps)
            encodeParams.videoFps = Int32(videoFps)
            encodeParams.videoWidth = Int32(videoWidth)
            encodeParams.videoHeight = Int32(videoHeight)
            rtcVideoEncodeParams[RtcMediaTarget.RTC_MEDIA_TARGET_AUDIO_DEFAULT] = encodeParams
            
            
            rtcParams.videoMaxBitrate = Int32(videoMaxkbps)
            rtcParams.videoMinBitrate = Int32(videoMinkbps)
            
            rtcParams.audioSampleRate = Int32(audioFrequency)
            
            rtcParams.isEnableJitterRetransmission = enableJitterRetransmission
            rtcParams.isEnableFixedResolution = enableFixedResolution
            rtcParams.isMultiPlayerModel = isMultiPlayerModel
            
            rtcParams.audioBitrate = Int32(audioMaxkbps)
            rtcParams.audioBitrateMode = audioBitrateMode == 0 ? RtcAudioBitrateMode.RTC_AUDIO_BITRATE_CBR : RtcAudioBitrateMode.RTC_AUDIO_BITRATE_VBR
            rtcParams.audioChannelTransport = transportAudioChannel == 0 ? RtcTransportAudioChannel.RTC_AUDIO_MONO: RtcTransportAudioChannel.RTC_AUDIO_STEREO
            
            rtcParams.audioCodeComplex = Int32(audioCodecComplex)
            rtcParams.playoutDelayAudioOnly = Int32(audioPlayoutDelay)
            
            rtcParams.isEnableExternalRender = videoRenderMode == 0 ? false : true
            
            rtcParams.isEnableHighProfile = enableHighProfile
            
            rtcParams.isEnableJitterRetransmission = enableJitterRetransmission
            // rtcParams.MediaServerIP = mediaServerIP
            
            rtcParams.audioLevelEnable = enableAudioLevel
            rtcParams.audioLevelTopCount = Int32(audioLevelTopCount)
            rtcParams.isUsingLevelControl = enableReportAudioLevel
            
            if(inputAudioChannel <= 1) {
                rtcParams.audioChannelTransport = RtcTransportAudioChannel.RTC_AUDIO_MONO
            } else {
                rtcParams.audioChannelTransport = RtcTransportAudioChannel.RTC_AUDIO_STEREO
            }
            
            baiduRtcRoom!.setParamSettings(rtcParams, paramType: RtcParamSettingType.RTC_PARAM_SETTINGS_ALL)
            result(nil)
        }
    }
    
    /**
     设置信令url
     */
    private func setMediaServerURL(call: FlutterMethodCall, result: @escaping FlutterResult) {
        if let mediaServerURL = CommonUtils.getParamByKey(call: call, result: result, param: "MediaServerURL") as? String,
           let port = CommonUtils.getParamByKey(call: call, result: result, param: "port") as? String {
            var url: String = mediaServerURL
            if(mediaServerURL.contains("wss://")) {
                url = url.replacingOccurrences(of: "wss://", with: "")
                if(mediaServerURL.contains("/janus")) {
                    url = url.replacingOccurrences(of: "/janus", with: "")
                }
            }
            baiduRtcRoom!.setSignalServerWithUrl(mediaServerURL)
            result(nil)
        }
    }
    
    /**
     * 进入房间
     */
    private func loginRtcRoom(call: FlutterMethodCall, result: @escaping FlutterResult) {
        if let roomId = CommonUtils.getParamByKey(call: call, result: result, param: "roomId") as? String,
           let userId = CommonUtils.getParamByKey(call: call, result: result, param: "userId") as? String,
           let displayName = CommonUtils.getParamByKey(call: call, result: result, param: "displayName") as? String,
           let isCompulsive = CommonUtils.getParamByKey(call: call, result: result, param: "isCompulsive") as? Bool {
            
            let value = baiduRtcRoom!.loginRtcRoom(withRoomName: roomId, userID: Int(userId)!,
                                                   displayName: displayName, isCompulsive: isCompulsive)
            result(value)
        }
    }
    
    /**
     * 离开房间
     */
    private func logoutRtcRoom(call: FlutterMethodCall, result: @escaping FlutterResult) {
        baiduRtcRoom!.logoutRtcRoom()
        result(true)
    }
    
    /**
     是否开启日志
     */
    private func setVerbose(call: FlutterMethodCall, result: @escaping FlutterResult) {
        if let isVerbose = CommonUtils.getParamByKey(call: call, result: result, param: "bOnVerbose") as? Bool {
            BaiduRtcRoomApi.setVerbose(isVerbose)
            result(nil)
        }
    }
    
    /**
     RTC质量监控数据上报
     */
    private func enableStatsToServer(call: FlutterMethodCall, result: @escaping FlutterResult) {
        if let isEnable = CommonUtils.getParamByKey(call: call, result: result, param: "isEnable") as? Bool,
           let qualityMonitorEnv = CommonUtils.getParamByKey(call: call, result: result, param: "qualityMonitorEnv") as? String {
            baiduRtcRoom!.enableStats(toServer: isEnable, qualityMonitorEnv: qualityMonitorEnv)
            result(nil)
        }
        
    }
    
    /**
     RTC异常信息上报
     */
    private func enableErrorInfoToServer(call: FlutterMethodCall, result: @escaping FlutterResult) {
        
        if let isEnable = CommonUtils.getParamByKey(call: call, result: result, param: "isEnable") as? Bool {
            baiduRtcRoom!.enableErrorInfoReprot(isEnable)
            result(nil)
        }
    }
    
    /**
     不支持？
     */
    private func setRecording(call: FlutterMethodCall, result: @escaping FlutterResult) {
        
    }
    
    /**
     开始推流
     */
    private func startPublish(call: FlutterMethodCall, result: @escaping FlutterResult) {
        baiduRtcRoom!.publishStreaming()
        result(nil)
    }
    
    /**
     结束推流
     */
    private func stopPublish(call: FlutterMethodCall, result: @escaping FlutterResult) {
        baiduRtcRoom!.stopPublishStreaming(false)
        result(nil)
    }
    
    /**
     订阅用户
     */
    private func subscribeStreaming(call: FlutterMethodCall, result: @escaping FlutterResult) {
        if let userId = CommonUtils.getParamByKey(call: call, result: result, param: "userId") as? NSNumber {
            var array: Array<NSNumber> = []
            array.append(userId)
            baiduRtcRoom!.subsribeStreaming(array)
            result(nil)
        }
    }
    
    /**
     订阅用户
     */
    private func subscribeStreamingWithViewId(call: FlutterMethodCall, result: @escaping FlutterResult) {
        if let userId = CommonUtils.getParamByKey(call: call, result: result, param: "userId") as? NSNumber {
            var array: Array<NSNumber> = []
            array.append(userId)
            baiduRtcRoom!.subsribeStreaming(array)
            result(nil)
        }
    }
    
    /**
     停止订阅用户
     */
    private func stopSubscribeStreaming(call: FlutterMethodCall, result: @escaping FlutterResult) {
        if let userId = CommonUtils.getParamByKey(call: call, result: result, param: "userId") as? NSNumber {
            var array: Array<NSNumber> = []
            array.append(userId)
            baiduRtcRoom!.stopSubscribeStreaming(array)
            result(nil)
        }
    }
    
    /**
     踢人
     */
    private func kickOffUserWithId(call: FlutterMethodCall, result: @escaping FlutterResult) {
        if let userId = CommonUtils.getParamByKey(call: call, result: result, param: "userId") as? NSInteger{
            baiduRtcRoom!.kickOffUser(withId: userId)
            result(nil)
        }
    }
    
    /**
     禁言
     */
    private func shutUpUserWithId(call: FlutterMethodCall, result: @escaping FlutterResult) {
        if let userId = CommonUtils.getParamByKey(call: call, result: result, param: "userId") as? NSInteger {
            baiduRtcRoom!.shutUpUser(withId: userId, isDisable: true)
            result(nil)
        }
    }
    
    /**
     解禁言
     */
    private func unShutUpUserWithId(call: FlutterMethodCall, result: @escaping FlutterResult) {
        if let userId = CommonUtils.getParamByKey(call: call, result: result, param: "userId") as? NSInteger {
            baiduRtcRoom!.shutUpUser(withId: userId, isDisable: false)
            result(nil)
        }
    }
    
    /**
     解散房间
     */
    private func disbandRoom(call: FlutterMethodCall, result: @escaping FlutterResult) {
        baiduRtcRoom!.disbandRoom()
        result(nil)
    }
    
    /**
     * 开始视频预览
     *
     * @param call
     * @param result
     */
    private func startPreview(call: FlutterMethodCall, result: @escaping FlutterResult) {
        baiduRtcRoom!.startPreview()
        result(nil)
    }
    
    /**
     * 停止视频预览
     *
     * @param call
     * @param result
     */
    private func stopPreview(call: FlutterMethodCall, result: @escaping FlutterResult) {
        baiduRtcRoom!.setLocalDisplay(nil)
        baiduRtcRoom!.stopPreview()
        result(nil)
    }
    
    /**
     不支持
     */
    private func setCameraID(call: FlutterMethodCall, result: @escaping FlutterResult) {
        
    }
    
    /**
     切换摄像头
     */
    private func switchCamera(call: FlutterMethodCall, result: @escaping FlutterResult) {
        baiduRtcRoom!.switchCamera()
        result(nil)
    }
    
    /**
     关闭/打开摄像头
     */
    private func muteCamera(call: FlutterMethodCall, result: @escaping FlutterResult) {
        if let muted = CommonUtils.getParamByKey(call: call, result: result, param: "muted") as? Bool {
            baiduRtcRoom!.muteCamera(muted)
            result(nil)
        }
        
    }
    
    /**
     摄像头对焦
     */
    private func cameraFocusWithPoint(call: FlutterMethodCall, result: @escaping FlutterResult) {
        if let positionX = CommonUtils.getParamByKey(call: call, result: result, param: "positionX") as? Double,
           let positionY = CommonUtils.getParamByKey(call: call, result: result, param: "positionY") as? Double {
            
            let point = CGPoint.init(x: positionX, y: positionY)
            let size = CGSize()
            baiduRtcRoom!.cameraFocus(with: point, andPlaneSize: size)
            result(nil)
        }
    }
    
    /**
     不支持？
     */
    private func isFocusSupported(call: FlutterMethodCall, result: @escaping FlutterResult) {
        
    }
    
    /**
     不支持？
     */
    private func setCameraZoom(call: FlutterMethodCall, result: @escaping FlutterResult) {
        
    }
    
    /**
     不支持？
     */
    private func getMaxCameraZoom(call: FlutterMethodCall, result: @escaping FlutterResult) {
        
    }
    
    /**
     不支持？
     */
    private func isCameraZoomSupported(call: FlutterMethodCall, result: @escaping FlutterResult) {
        
    }
    
    /**
     打开/关闭麦克风
     */
    private func muteMicphone(call: FlutterMethodCall, result: @escaping FlutterResult) {
        if let muted = CommonUtils.getParamByKey(call: call, result: result, param: "muted") as? Bool {
            baiduRtcRoom!.muteMicphone(muted)
            result(nil)
        }
    }
    
    /**
     是否关闭mic
     */
    private func enableMicCapture(call: FlutterMethodCall, result: @escaping FlutterResult) {
        if let muted = CommonUtils.getParamByKey(call: call, result: result, param: "enableMic") as? Bool {
            baiduRtcRoom!.enableLocalAudio(muted)
            result(nil)
        }
    }
    
    /**
     开关扬声器
     */
    private func switchLoundSpeaker(call: FlutterMethodCall, result: @escaping FlutterResult) {
        baiduRtcRoom!.switchLoundSpeaker()
        result(nil)
    }
    
    /**
     预置听筒/扬声器
     */
    private func presetLoudSpeaker(call: FlutterMethodCall, result: @escaping FlutterResult) {
        
        if let isPresetLoudSpeaker = CommonUtils.getParamByKey(call: call, result: result, param: "isPresetLoudSpeaker") as? Bool {
            baiduRtcRoom!.presetLoudSpeaker(isPresetLoudSpeaker)
            result(nil)
        }
    }
    
    /**
     不支持？
     */
    private func isSpeakerOn(call: FlutterMethodCall, result: @escaping FlutterResult) {
        
    }
    
    private func setLocalDisplay(call: FlutterMethodCall, result: @escaping FlutterResult) {
        
    }
    
    private func setRemoteDisplay(call: FlutterMethodCall, result: @escaping FlutterResult) {
        
    }
    
    private func setRemoteVideoPlayState(call: FlutterMethodCall, result: @escaping FlutterResult) {
        if let stats = CommonUtils.getParamByKey(call: call, result: result, param: "stats") as? Bool,
           let userId = CommonUtils.getParamByKey(call: call, result: result, param: "userId") as? NSInteger {
            baiduRtcRoom!.setRemoteVideoPlayState(stats, userId: userId)
            result(nil)
        }
    }
    
    private func removeRemoteDisplay(call: FlutterMethodCall, result: @escaping FlutterResult) {
        if let userId = CommonUtils.getParamByKey(call: call, result: result, param: "userId") as? Int {
            baiduRtcRoom!.setRemoteDisplay(nil, userId: userId)
            result(nil)
        }
    }
    
    /**
     不支持？
     */
    private func isPeerConnectionFactoryReady(call: FlutterMethodCall, result: @escaping FlutterResult) {
        
    }
    
    /**
     发送data channel 数据
     */
    private func sendData(call: FlutterMethodCall, result: @escaping FlutterResult) {
        if let data = CommonUtils.getParamByKey(call: call, result: result, param: "data") as? String {
            
            baiduRtcRoom!.sendMessage(data)
            result(nil)
        }
    }
    
    /**
     信令发送数据
     */
    private func sendMessageToUser(call: FlutterMethodCall, result: @escaping FlutterResult) {
        if let msg = CommonUtils.getParamByKey(call: call, result: result, param: "msg") as? String,
           let userId = CommonUtils.getParamByKey(call: call, result: result, param: "userId") as? NSNumber {
            baiduRtcRoom!.sendMessage2(withUserId: msg, userId: userId)
            result(nil)
        }
    }
    
    /**
     设置用户attribute
     */
    private func setUserAttribute(call: FlutterMethodCall, result: @escaping FlutterResult) {
        if let attribute = CommonUtils.getParamByKey(call: call, result: result, param: "attribute") as? String {
            baiduRtcRoom!.setUserAttribute(attribute)
            result(nil)
        }
    }
    
    /**
     获取用户attribute
     */
    private func getUserAttribute(call: FlutterMethodCall, result: @escaping FlutterResult) {
        if let userId = CommonUtils.getParamByKey(call: call, result: result, param: "userId") as? NSNumber {
            baiduRtcRoom!.getUserAttribute(userId)
            result(nil)
        }
    }
    
    /**
     不支持？
     */
    private func enableExternalVideoCapturer(call: FlutterMethodCall, result: @escaping FlutterResult) {
        
    }
    
    /**
     不支持？
     */
    private func enableExternalAudioRecord(call: FlutterMethodCall, result: @escaping FlutterResult) {
        
    }
    
    /**
     不支持？
     */
    private func isExternalAudioRecord(call: FlutterMethodCall, result: @escaping FlutterResult) {
        
    }
    
    /**
     不支持？
     */
    private func enableAudioMix(call: FlutterMethodCall, result: @escaping FlutterResult) {
        
    }
    
    /**
     是否开启音频自动增益
     */
    private func enableAgc(call: FlutterMethodCall, result: @escaping FlutterResult) {
        if let isAgc = CommonUtils.getParamByKey(call: call, result: result, param: "isAgc") as? Bool {
            baiduRtcRoom!.enableAgc(isAgc)
            result(nil)
        }
    }
    
    /**
     不支持？
     */
    private func enableAec(call: FlutterMethodCall, result: @escaping FlutterResult) {
        
    }
    
    /**
     是否开启音频噪声抑制
     */
    private func enableAns(call: FlutterMethodCall, result: @escaping FlutterResult) {
        if let isAns = CommonUtils.getParamByKey(call: call, result: result, param: "isAns") as? Bool {
            baiduRtcRoom!.enableAns(isAns)
            result(nil)
        }
    }
    
    
    /**
     不支持
     */
    private func enableBdAGC(call: FlutterMethodCall, result: @escaping FlutterResult) {
        
    }
    
    /**
     不支持
     */
    private func enableBdAEC(call: FlutterMethodCall, result: @escaping FlutterResult) {
        
    }
    
    /**
     不支持
     */
    private func enableBdANS(call: FlutterMethodCall, result: @escaping FlutterResult) {
        
    }
    
    /**
     设置声音输出方式
     */
    private func setSoundMod(call: FlutterMethodCall, result: @escaping FlutterResult) {
        if let soundMod = CommonUtils.getParamByKey(call: call, result: result, param: "soundMod") as? Int {
            let mode: RtcSoundMode
            if (soundMod == 0) {
                mode = RtcSoundMode.RTC_SOUND_MODE_SPEAKER
            } else {
                mode = RtcSoundMode.RTC_SOUND_MODE_EAR
            }
            baiduRtcRoom!.setSoundMode(mode)
            result(nil)
        }
    }
    
    private func muteSpeaker(call: FlutterMethodCall, result: @escaping FlutterResult) {
        if let muted = CommonUtils.getParamByKey(call: call, result: result, param: "muted") as? Bool {
            baiduRtcRoom!.muteSpeaker(muted)
            result(nil)
        }
    }
    
    private func startRoomMediaRelay(call: FlutterMethodCall, result: @escaping FlutterResult) {
        if let destRoomName = CommonUtils.getParamByKey(call: call, result: result, param: "destRoomName") as? String,
           let userId = CommonUtils.getParamByKey(call: call, result: result, param: "userId") as? NSInteger,
           let token = CommonUtils.getParamByKey(call: call, result: result, param: "token")as? String {
            baiduRtcRoom!.startRoomMediaRelay(destRoomName, userId: userId, token: token)
            result(nil)
        }
        
    }
    
    private func stopRoomMediaRelay(call: FlutterMethodCall, result: @escaping FlutterResult) {
        if let destRoomName = CommonUtils.getParamByKey(call: call, result: result, param: "destRoomName") as? String,
           let userId = CommonUtils.getParamByKey(call: call, result: result, param: "userId") as? NSInteger {
            baiduRtcRoom!.stopRoomMediaRelay(destRoomName, userId: userId)
            result(nil)
        }
    }
    
    private func stopRoomMediaRelayAll(call: FlutterMethodCall, result: @escaping FlutterResult) {
        baiduRtcRoom!.stopRoomMediaRelayAll()
        result(nil)
    }
    
    private func setUserPlaybackVolume(call: FlutterMethodCall, result: @escaping FlutterResult) {
        if let userId = CommonUtils.getParamByKey(call: call, result: result, param: "userId") as? NSInteger,
           let volume = CommonUtils.getParamByKey(call: call, result: result, param: "volume") as? Float {
            baiduRtcRoom!.setRemoteAudioPlayVolume(volume, userId: userId)
            result(nil)
        }
        
    }
    
    /**
     不支持？
     */
    private func setRoomMode(call: FlutterMethodCall, result: @escaping FlutterResult) {
        
    }
    
}
