package com.baidu.cloud.bdcloud_rtc.listener;

import android.os.Handler;
import android.os.Looper;

import com.baidu.rtc.BaiduRtcRoom;

import org.json.JSONObject;

import java.math.BigInteger;
import java.nio.ByteBuffer;
import java.util.HashMap;
import java.util.Map;

import io.flutter.plugin.common.MethodChannel;

/**
 * 百度云RTC 房间通信回调
 */
public class BRTCRoomCallback implements BaiduRtcRoom.BaiduRtcRoomDelegate {

    private static final String TAG = BRTCRoomCallback.class.getName();

    /**
     * 监听器回调的方法名
     */
    private static final String LISTENER_FUNC_NAME = "onBRTCCallback";

    /**
     * 与Flutter的通信管道
     */
    private MethodChannel channel;
    private Handler handler;

    public BRTCRoomCallback(MethodChannel channel) {
        this.channel = channel;
        this.handler = new Handler(Looper.getMainLooper());
    }

    /**
     * 调用回调
     *
     * @param delegateType 类型
     * @param params       参数
     */
    private void invokeListener(final String delegateType, final Object params) {
        Map<String, Object> resultParams = new HashMap<>();
        resultParams.put("type", delegateType);
        if (params != null) {
            resultParams.put("params", params);
        }
        JSONObject jsonObject = new JSONObject(resultParams);
        handler.post(new Runnable() {
            @Override
            public void run() {
                channel.invokeMethod(LISTENER_FUNC_NAME, jsonObject.toString());
            }
        });
    }

    @Override
    public void onRoomEventUpdate(int roomEvents, long data, String extra_info) {
        Map<String, Object> params = new HashMap<>();
        params.put("eventCode", roomEvents);
        params.put("data", data);
        params.put("extra_info", extra_info);
        this.invokeListener("onRoomEventUpdate", params);
    }

    @Override
    public void onPeerConnectStateUpdate(boolean uplink, int state, String extinfo) {
        Map<String, Object> params = new HashMap<>();
        params.put("connectState", state);
        this.invokeListener("onPeerConnectStateUpdate", params);
    }

    @Override
    public void onStreamInfoUpdate(String[] streamIds) {
        Map<String, Object> params = new HashMap<>();
        params.put("streamIds", streamIds);
        this.invokeListener("onStreamInfoUpdate", params);
    }

    @Override
    public void onErrorInfoUpdate(int errorInfo) {
        Map<String, Object> params = new HashMap<>();
        params.put("errorInfo", errorInfo);
        this.invokeListener("onErrorInfoUpdate", params);
    }

    @Override
    public void onEngineStatisticsInfo(BigInteger handleId, Object statistics) {
        Map<String, Object> params = new HashMap<>();
        params.put("handleId", handleId);
        params.put("statistics", statistics);
        this.invokeListener("onEngineStatisticsInfo", params);
    }

    @Override
    public void onNetworkQuality(long l, int i, int i1) {

    }

    @Override
    public void onRoomDataMessage(ByteBuffer data) {
        Map<String, Object> params = new HashMap<>();
        params.put("message", data);
        this.invokeListener("onRoomDataMessage", params);
    }

    @Override
    public void onAudioVolumeIndication(BaiduRtcRoom.RtcRoomAudioLevel[] rtcRoomAudioLevels) {

    }
}