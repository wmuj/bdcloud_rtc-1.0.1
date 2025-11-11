package com.baidu.cloud.bdcloud_rtc;

import android.content.Context;
import android.util.Log;

import androidx.annotation.NonNull;

import com.baidu.cloud.bdcloud_rtc.listener.BRTCRoomCallback;
import com.baidu.cloud.bdcloud_rtc.util.CommonUtil;
import com.baidu.cloud.bdcloud_rtc.view.BRTCVideoFactory;
import com.baidu.cloud.bdcloud_rtc.view.BRTCVideoSurfaceView;
import com.baidu.rtc.BaiduRtcRoom;
import com.baidu.rtc.RtcParameterSettings;
import com.webrtc.Logging;

import org.json.JSONException;
import org.json.JSONObject;

import java.lang.reflect.Method;
import java.nio.ByteBuffer;

import io.flutter.embedding.engine.plugins.FlutterPlugin;
import io.flutter.plugin.common.BinaryMessenger;
import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel;
import io.flutter.plugin.common.MethodChannel.MethodCallHandler;
import io.flutter.plugin.common.MethodChannel.Result;
// import io.flutter.plugin.common.PluginRegistry.Registrar;
import io.flutter.plugin.platform.PlatformViewRegistry;

/**
 * 安卓中间层-百度云视频通话功能的主要接口类
 */
public class BRTCCloudPlugin implements FlutterPlugin, MethodCallHandler {
    /**
     * plugin bdcloud_rtc method channel name, {@link lib/brtc_cloud.dart::PLUGIN_METHOD_CHANNEL_BRTCCLOUD}
     */
    private static final String PLUGIN_METHOD_CHANNEL_BRTCCLOUD = "BRTCCloudChannel";
    private static final String TAG = "[Android] BRTCCloudPlugin";
    private BinaryMessenger bRtcMessenger;
    private Context bRtcContext;
    private MethodChannel channel;
    private PlatformViewRegistry platformRegistry;

    private BaiduRtcRoom bRtcRoom;
    private BRTCRoomCallback bRtcCallback;
    private static BRTCCloudPlugin sPluginInstance;

    public BRTCCloudPlugin() {
    }

    private BRTCCloudPlugin(
            BinaryMessenger messenger,
            Context context,
            MethodChannel channel,
            PlatformViewRegistry registry) {
        this.bRtcMessenger = messenger;
        this.bRtcContext = context;
        this.channel = channel;
        this.platformRegistry = registry;
        channel.setMethodCallHandler(this);
    }

    public static BRTCCloudPlugin getPluginInstance() {
        return sPluginInstance;
    }

    public static String getVersion() {
        return BaiduRtcRoom.version();
    }

    public BaiduRtcRoom getBaiduRtcRoom() {
        return bRtcRoom;
    }

    @Override
    public void onAttachedToEngine(@NonNull FlutterPluginBinding flutterPluginBinding) {
        Log.i(TAG, "BRTCCloudPlugin onAttachedToEngine");
        final MethodChannel channel = new MethodChannel(flutterPluginBinding.getBinaryMessenger(),
                PLUGIN_METHOD_CHANNEL_BRTCCLOUD);
        sPluginInstance = new BRTCCloudPlugin(
                flutterPluginBinding.getBinaryMessenger(),
                flutterPluginBinding.getApplicationContext(),
                channel,
                flutterPluginBinding.getPlatformViewRegistry());
    }

    @Override
    public void onDetachedFromEngine(@NonNull FlutterPluginBinding binding) {
        Log.i(TAG, "BRTCCloudPlugin onDetachedFromEngine");
        getPluginInstance().channel.setMethodCallHandler(null);
    }

//     public static void registerWith(Registrar registrar) {
// //        if (registrar.activity() == null) {
// //            return;
// //        }
// //        final MethodChannel channel = new MethodChannel(registrar.messenger(), PLUGIN_METHOD_CHANNEL_BRTCCLOUD);
// //        channel.setMethodCallHandler(new BRTCCloudPlugin());
//     }

    @Override
    public void onMethodCall(@NonNull MethodCall call, @NonNull Result result) {
        Logging.d(TAG, "|method=" + call.method + "|arguments=" + call.arguments);
        try {
            Method method = BRTCCloudPlugin.class.getDeclaredMethod(call.method, MethodCall.class, Result.class);
            method.invoke(this, call, result);
        } catch (NoSuchMethodException e) {
            Logging.e(TAG, "|method=" + call.method + "|arguments=" + call.arguments + "|error=" + e);
        } catch (IllegalAccessException e) {
            Logging.e(TAG, "|method=" + call.method + "|arguments=" + call.arguments + "|error=" + e);
        } catch (Exception e) {
            Logging.e(TAG, "|method=" + call.method + "|arguments=" + call.arguments + "|error=" + e);
        }
    }

    /**
     * 创建 BRTCCloud 单例
     */
    private void initWithAppID(MethodCall call, Result result) {
        // 初始化实例
        String appId = CommonUtil.getParam(call, result, "appId");
        String token = CommonUtil.getParam(call, result, "token");
        String cpuType = CommonUtil.getParam(call, result, "cpuType");
        boolean isEnableSoLaterLoad = CommonUtil.getParam(call, result, "isEnableSoLaterLoad");
        bRtcCallback = new BRTCRoomCallback(channel);
        bRtcRoom = BaiduRtcRoom.initWithAppID(bRtcContext, appId, token, cpuType, isEnableSoLaterLoad);

        platformRegistry.registerViewFactory(
                BRTCVideoSurfaceView.BRTC_VIDEO_LOCAL_VIEW_CHANNEL,
                new BRTCVideoFactory(bRtcContext, bRtcMessenger, "local"));

        platformRegistry.registerViewFactory(
                BRTCVideoSurfaceView.BRTC_VIDEO_REMOTE_VIEW_CHANNEL,
                new BRTCVideoFactory(bRtcContext, bRtcMessenger, "remote"));

        platformRegistry.registerViewFactory(
                BRTCVideoSurfaceView.BRTC_VIDEO_SURFACEVIEW_CHANNEL,
                new BRTCVideoFactory(bRtcContext, bRtcMessenger, ""));

        bRtcRoom.setBaiduRtcRoomDelegate(bRtcCallback);
        result.success(null);
    }

    /**
     * 销毁 BRTCCloud 单例
     */
    private void destroyInstance(MethodCall call, Result result) {
        bRtcCallback = null;
        bRtcRoom = null;
        result.success(null);
    }

    private void setParamSettings(MethodCall call, Result result) {
        String configParamsStr = CommonUtil.getParam(call, result, "configParams");

        try {
            JSONObject jsonObject = new JSONObject(configParamsStr);
            RtcParameterSettings parameterSettings = new RtcParameterSettings();
            parameterSettings.AutoPublish = jsonObject.optBoolean("autoPublish");
            parameterSettings.AutoSubScribe = jsonObject.optBoolean("autoSubscribe");
            parameterSettings.EnableMultistream = jsonObject.optBoolean("enableMultistream");
            parameterSettings.VideoMaxkbps = jsonObject.optInt("videoMaxkbps");
            parameterSettings.VideoMinkbps = jsonObject.optInt("videoMinkbps");
            parameterSettings.VideoFps = jsonObject.optInt("videoFps");
            parameterSettings.AudioFrequency = jsonObject.optInt("audioFrequency");
            parameterSettings.enableJitterRetransmission = jsonObject.optBoolean("enableJitterRetransmission");
            parameterSettings.EnableFixedResolution = jsonObject.optBoolean("enableFixedResolution");
            parameterSettings.inputAudioChannel = jsonObject.optInt("inputAudioChannel");
            parameterSettings.HasVideo = jsonObject.optBoolean("hasVideo");
            parameterSettings.HasAudio = jsonObject.optBoolean("hasAudio");
            parameterSettings.VideoWidth = jsonObject.optInt("videoWidth");
            parameterSettings.VideoHeight = jsonObject.optInt("videoHeight");
            parameterSettings.HasData = jsonObject.optBoolean("hasData");
            parameterSettings.VideoCodec = jsonObject.optString("videoCodec");
            parameterSettings.AudioCodec = jsonObject.optString("audioCodec");

            parameterSettings.AudioMaxkbps = jsonObject.optInt("audioMaxkbps");
            parameterSettings.audioBitrateMode = jsonObject.optInt("audioBitrateMode") == 0
                    ? RtcParameterSettings.RtcAudioBitrateMode.RTC_AUDIO_BITRATE_CBR
                    : RtcParameterSettings.RtcAudioBitrateMode.RTC_AUDIO_BITRATE_VBR;
            parameterSettings.transportAudioChannel = jsonObject.optInt("transportAudioChannel") == 0
                    ? RtcParameterSettings.RtcAudioChannel.RTC_AUDIO_MONO
                    : RtcParameterSettings.RtcAudioChannel.RTC_AUDIO_STEREO;

            parameterSettings.AudioBufferPackets = jsonObject.optInt("audioBufferPackets");

            parameterSettings.AudioCodecComplex = jsonObject.optInt("audioCodecComplex");
            parameterSettings.AudioPlayoutDelay = jsonObject.optInt("audioPlayoutDelay");
            parameterSettings.ConnectionTimeoutMs = jsonObject.optInt("connectionTimeoutMs");
            parameterSettings.ReadTimeoutMs = jsonObject.optInt("readTimeoutMs");
            parameterSettings.audioContentType = jsonObject.optInt("audioContentType");
            parameterSettings.VideoRenderMode = jsonObject.optInt("videoRenderMode") == 0
                    ? RtcParameterSettings.RtcVideoRenderMode.RTC_VIDEO_RENDER_MODE_INTERNAL
                    : RtcParameterSettings.RtcVideoRenderMode.RTC_VIDEO_RENDER_MODE_EXTERNAL;
            parameterSettings.MicPhoneMuted = jsonObject.optBoolean("micPhoneMuted");
            parameterSettings.CameraMuted = jsonObject.optBoolean("cameraMuted");
            parameterSettings.EnableFixedResolution = jsonObject.optBoolean("enableFixedResolution");
            parameterSettings.DisableExtraCamera = jsonObject.optBoolean("disableExtraCamera");
            parameterSettings.EnableHighProfile = jsonObject.optBoolean("enableHighProfile");
            parameterSettings.EnableHisiH264HW = jsonObject.optBoolean("enableHisiH264HW");
            parameterSettings.EnableMTKH264Decode = jsonObject.optBoolean("enableMTKH264Decode");
            parameterSettings.EnableAacCodec = jsonObject.optBoolean("enableAacCodec");
            parameterSettings.enableJitterRetransmission = jsonObject.optBoolean("enableJitterRetransmission");
            parameterSettings.MediaServerIP = jsonObject.optString("mediaServerIP");
            parameterSettings.EncodeBitrateMode = jsonObject.optInt("encodeBitrateMode");
            parameterSettings.EnableAudioLevel = jsonObject.optBoolean("enableAudioLevel");
            parameterSettings.AudioLevelTopCount = jsonObject.optInt("audioLevelTopCount");
            parameterSettings.forceSoftwareEncoder = jsonObject.optBoolean("forceSoftwareEncoder");
            parameterSettings.forceSoftwareDecoder = jsonObject.optBoolean("forceSoftwareDecoder");
            parameterSettings.enableLowLatencyMode = jsonObject.optBoolean("enableLowLatencyMode");
            parameterSettings.disableDropFrame = jsonObject.optBoolean("disableDropFrame");
            parameterSettings.weakNetworkPolicy = jsonObject.optInt("weakNetworkPolicy");
            parameterSettings.enableReportAudioLevel = jsonObject.optBoolean("enableReportAudioLevel");
            parameterSettings.disableBluetoothSocMode = jsonObject.optBoolean("disableBluetoothSocMode");

            bRtcRoom.setParamSettings(parameterSettings,
                    RtcParameterSettings.RtcParamSettingType.RTC_PARAM_SETTINGS_ALL);
        } catch (JSONException e) {
            e.printStackTrace();
        }
    }

    private void setBaiduRtcAppID(MethodCall call, Result result) {
        String appId = CommonUtil.getParam(call, result, "appId");
        String tokenStr = CommonUtil.getParam(call, result, "tokenStr");
        bRtcRoom.setBaiduRtcAppID(appId, tokenStr);
    }

    /**
     * 进入房间
     */
    private void loginRtcRoom(MethodCall call, Result result) {
        String roomId = CommonUtil.getParam(call, result, "roomId");
        String userId = CommonUtil.getParam(call, result, "userId");
        String displayName = CommonUtil.getParam(call, result, "displayName");
        boolean isCompulsive = CommonUtil.getParam(call, result, "isCompulsive");

        boolean value = bRtcRoom.loginRtcRoomWithRoomName(roomId, Long.parseLong(userId), displayName, isCompulsive);
        result.success(value);
    }

    /**
     * 离开房间
     */
    private void logoutRtcRoom(MethodCall call, Result result) {
        bRtcRoom.destroy();
        result.success(true);
    }

    private void setVerbose(MethodCall call, Result result) {
        boolean isVerbose = CommonUtil.getParam(call, result, "bOnVerbose");
        BaiduRtcRoom.setVerbose(isVerbose);
        result.success(null);
    }

    private void enableStatsToServer(MethodCall call, Result result) {
        boolean isEnable = CommonUtil.getParam(call, result, "isEnable");
        String qualityMonitorEnv = CommonUtil.getParam(call, result, "qualityMonitorEnv");
        bRtcRoom.enableErrorInfoToServer(isEnable, qualityMonitorEnv);
    }

    private void enableErrorInfoToServer(MethodCall call, Result result) {
        boolean isEnable = CommonUtil.getParam(call, result, "isEnable");
        String monitorEnv = CommonUtil.getParam(call, result, "monitorEnv");
        bRtcRoom.enableErrorInfoToServer(isEnable, monitorEnv);
    }

    private void setRecording(MethodCall call, Result result) {
        boolean isRecord = CommonUtil.getParam(call, result, "isRecord");
        bRtcRoom.setRecording(isRecord);
    }

    private void startPublish(MethodCall call, Result result) {
        bRtcRoom.startPublish();
        result.success(null);
    }

    private void stopPublish(MethodCall call, Result result) {
        bRtcRoom.stopPublish();
        result.success(null);
    }


    private void subscribeStreaming(MethodCall call, Result result) {
        int userId = CommonUtil.getParam(call, result, "userId");
        bRtcRoom.subscribeStreaming(userId);
        result.success(null);
    }

    private void subscribeStreamingWithViewId(MethodCall call, Result result) {
        int viewId = CommonUtil.getParam(call, result, "viewId");
        int userId = CommonUtil.getParam(call, result, "userId");
        bRtcRoom.subscribeStreaming(viewId, userId);
        result.success(null);
    }

    private void stopSubscribeStreaming(MethodCall call, Result result) {
        int userId = CommonUtil.getParam(call, result, "userId");
        bRtcRoom.stopSubscribeStreaming(userId);
        result.success(null);
    }

    private void kickOffUserWithId(MethodCall call, Result result) {
        int userId = CommonUtil.getParam(call, result, "userId");
        bRtcRoom.kickOffUserWithId(userId);
        result.success(null);
    }

    private void shutUpUserWithId(MethodCall call, Result result) {
        int userId = CommonUtil.getParam(call, result, "userId");
        bRtcRoom.shutUpUserWithId(userId, true);
        result.success(null);
    }

    private void unShutUpUserWithId(MethodCall call, Result result) {
        int userId = CommonUtil.getParam(call, result, "userId");
        bRtcRoom.shutUpUserWithId(userId, false);
        result.success(null);
    }

    private void disbandRoom(MethodCall call, Result result) {
        bRtcRoom.disbandRoom();
        result.success(null);
    }

    /**
     * 开始视频预览
     *
     * @param call
     * @param result
     */
    private void startPreview(MethodCall call, Result result) {
        bRtcRoom.startPreview();
        result.success(null);
    }

    /**
     * 停止视频预览
     *
     * @param call
     * @param result
     */
    private void stopPreview(MethodCall call, Result result) {
        bRtcRoom.stopPreview();
        result.success(null);
    }

    private void setCameraID(MethodCall call, Result result) {
        int cameraId = CommonUtil.getParam(call, result, "cameraId");
        bRtcRoom.setCameraID(cameraId);
        result.success(null);
    }

    private void switchCamera(MethodCall call, Result result) {
        bRtcRoom.switchCamera();
        result.success(null);
    }

    private void muteCamera(MethodCall call, Result result) {
        boolean muted = CommonUtil.getParam(call, result, "muted");
        bRtcRoom.muteCamera(muted);
        result.success(null);
    }

    private void cameraFocusWithPoint(MethodCall call, Result result) {
        float positionX = CommonUtil.getParam(call, result, "positionX");
        float positionY = CommonUtil.getParam(call, result, "positionY");
        bRtcRoom.cameraFocusWithPoint(positionX, positionY);
        result.success(null);
    }

    private void isFocusSupported(MethodCall call, Result result) {
        boolean value = bRtcRoom.isFocusSupported();
        result.success(value);
    }

    private void setCameraZoom(MethodCall call, Result result) {
        int zoomValue = CommonUtil.getParam(call, result, "zoomValue");
        bRtcRoom.setCameraZoom(zoomValue);
        result.success(null);
    }

    private void getMaxCameraZoom(MethodCall call, Result result) {
        float value = bRtcRoom.getMaxCameraZoom();
        result.success(value);
    }

    private void isCameraZoomSupported(MethodCall call, Result result) {
        boolean value = bRtcRoom.isCameraZoomSupported();
        result.success(value);
    }

    private void muteMicphone(MethodCall call, Result result) {
        boolean muted = CommonUtil.getParam(call, result, "muted");
        bRtcRoom.muteMicphone(muted);
        result.success(null);
    }

    private void enableMicCapture(MethodCall call, Result result) {
        boolean enableMic = CommonUtil.getParam(call, result, "enableMic");
        bRtcRoom.enableMicCapture(enableMic);
        result.success(null);
    }

    private void switchLoundSpeaker(MethodCall call, Result result) {
        bRtcRoom.switchLoundSpeaker();
        result.success(null);
    }

    private void presetLoudSpeaker(MethodCall call, Result result) {
        boolean isPresetLoudSpeaker = CommonUtil.getParam(call, result, "isPresetLoudSpeaker");
        bRtcRoom.presetLoudSpeaker(isPresetLoudSpeaker);
        result.success(null);
    }

    private void isSpeakerOn(MethodCall call, Result result) {
        boolean value = bRtcRoom.isSpeakerOn();
        result.success(value);
    }

    private void setLocalDisplay(MethodCall call, Result result) {
        int viewId = CommonUtil.getParam(call, result, "viewId");
        bRtcRoom.setLocalDisplay(null);
        result.success(null);
    }

    private void setRemoteDisplay(MethodCall call, Result result) {
        int viewId = CommonUtil.getParam(call, result, "viewId");
        int userId = CommonUtil.getParam(call, result, "userId");
        bRtcRoom.setRemoteDisplay(null, userId);
        result.success(null);
    }

    private void removeRemoteDisplay(MethodCall call, Result result) {
        int userId = CommonUtil.getParam(call, result, "userId");
        bRtcRoom.removeRemoteDisplay(userId);
        result.success(null);
    }

    private void setRemoteVideoPlayState(MethodCall call, Result result) {
        boolean stats = CommonUtil.getParam(call, result, "stats");
        int userId = CommonUtil.getParam(call, result, "userId");
        bRtcRoom.setRemoteVideoPlayState(stats, userId);
        result.success(null);
    }

    private void isPeerConnectionFactoryReady(MethodCall call, Result result) {
        boolean value = bRtcRoom.isIsPeerConnectionFactoryReady();
        result.success(value);
    }

    private void setMediaServerURL(MethodCall call, Result result) {
        String MediaServerURL = CommonUtil.getParam(call, result, "MediaServerURL");
        bRtcRoom.setMediaServerURL(MediaServerURL);
        result.success(null);
    }

    private void sendData(MethodCall call, Result result) {
        String data = CommonUtil.getParam(call, result, "data");
        byte[] bytes = data.getBytes();
        bRtcRoom.sendData(ByteBuffer.wrap(bytes), 0);
        result.success(null);
    }

    private void sendMessageToUser(MethodCall call, Result result) {
        String msg = CommonUtil.getParam(call, result, "msg");
        int userId = CommonUtil.getParam(call, result, "userId");
        bRtcRoom.sendMessageToUser(msg, userId);
        result.success(null);
    }

    private void setUserAttribute(MethodCall call, Result result) {
        String attribute = CommonUtil.getParam(call, result, "attribute");
        bRtcRoom.setUserAttribute(attribute);
        result.success(null);
    }

    private void getUserAttribute(MethodCall call, Result result) {
        int userId = CommonUtil.getParam(call, result, "userId");
        bRtcRoom.getUserAttribute(userId);
        result.success(null);
    }

    private void enableExternalVideoCapturer(MethodCall call, Result result) {
        boolean isEnable = CommonUtil.getParam(call, result, "isEnable");
        bRtcRoom.enableExternalVideoCapturer(isEnable);
        result.success(null);
    }

    private void enableExternalAudioRecord(MethodCall call, Result result) {
        boolean isEnable = CommonUtil.getParam(call, result, "isEnable");
        bRtcRoom.enableExternalAudioRecord(isEnable);
        result.success(null);
    }

    private void isExternalAudioRecord(MethodCall call, Result result) {
        boolean value = bRtcRoom.isExternalAudioRecord();
        result.success(value);
    }

    private void enableAudioMix(MethodCall call, Result result) {
        boolean isEnable = CommonUtil.getParam(call, result, "isEnable");
        bRtcRoom.getBRTCAudioManager().enableAudioMix(isEnable);
        result.success(null);
    }

    private void enableAgc(MethodCall call, Result result) {
        boolean isAgc = CommonUtil.getParam(call, result, "isAgc");
        bRtcRoom.enableAgc(isAgc);
        result.success(null);
    }

    private void enableAec(MethodCall call, Result result) {
        boolean isAEc = CommonUtil.getParam(call, result, "isAEc");
        bRtcRoom.enableAec(isAEc);
        result.success(null);
    }

    private void enableAns(MethodCall call, Result result) {
        boolean isAns = CommonUtil.getParam(call, result, "isAns");
        bRtcRoom.enableAns(isAns);
        result.success(null);
    }


    private void enableBdAGC(MethodCall call, Result result) {
        boolean enableBdAGC = CommonUtil.getParam(call, result, "enableBdAGC");
        bRtcRoom.enableBdAGC(enableBdAGC);
        result.success(null);
    }

    private void enableBdAEC(MethodCall call, Result result) {
        boolean enableBdAEC = CommonUtil.getParam(call, result, "enableBdAEC");
        bRtcRoom.enableBdAEC(enableBdAEC);
        result.success(null);
    }

    private void enableBdANS(MethodCall call, Result result) {
        boolean enableBdANS = CommonUtil.getParam(call, result, "enableBdANS");
        bRtcRoom.enableAns(enableBdANS);
        result.success(null);
    }

    private void setSoundMod(MethodCall call, Result result) {
        int soundMod = CommonUtil.getParam(call, result, "soundMod");
        BaiduRtcRoom.RtcSoundMode mode;
        if (soundMod == 0) {
            mode = BaiduRtcRoom.RtcSoundMode.RTC_SOUND_MODE_SPEAKER;
        } else {
            mode = BaiduRtcRoom.RtcSoundMode.RTC_SOUND_MODE_EAR;
        }
        bRtcRoom.setSoundMod(mode);
        result.success(null);
    }

    private void muteSpeaker(MethodCall call, Result result) {
        boolean muted = CommonUtil.getParam(call, result, "muted");
        bRtcRoom.muteSpeaker(muted);
        result.success(null);
    }

    private void startRoomMediaRelay(MethodCall call, Result result) {
        String destRoomName = CommonUtil.getParam(call, result, "destRoomName");
        int userId = CommonUtil.getParam(call, result, "userId");
        String token = CommonUtil.getParam(call, result, "token");
        bRtcRoom.startRoomMediaRelay(destRoomName, userId, token);
        result.success(null);
    }

    private void stopRoomMediaRelay(MethodCall call, Result result) {
        String destRoomName = CommonUtil.getParam(call, result, "destRoomName");
        int userId = CommonUtil.getParam(call, result, "userId");
        bRtcRoom.stopRoomMediaRelay(destRoomName, userId);
        result.success(null);
    }

    private void stopRoomMediaRelayAll(MethodCall call, Result result) {
        bRtcRoom.stopRoomMediaRelayAll();
        result.success(null);
    }

    private void setUserPlaybackVolume(MethodCall call, Result result) {
        int userId = CommonUtil.getParam(call, result, "userId");
        int volume = CommonUtil.getParam(call, result, "volume");
        bRtcRoom.setUserPlaybackVolume(userId, volume);
        result.success(null);
    }

    private void setRoomMode(MethodCall call, Result result) {
        int roomMode = CommonUtil.getParam(call, result, "roomMode");
        BaiduRtcRoom.BdRtcRoomMode mode;
        if (roomMode == 1) {
            mode = BaiduRtcRoom.BdRtcRoomMode.BDRTC_ROOM_BIG_ROOM;
        } else {
            mode = BaiduRtcRoom.BdRtcRoomMode.BDRTC_ROOM_NORMAL;
        }
        bRtcRoom.setRoomMode(mode);
        result.success(null);
    }


}