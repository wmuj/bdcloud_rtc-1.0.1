package com.baidu.cloud.bdcloud_rtc.view;

import android.content.Context;
import android.util.Log;
import android.view.View;
import android.widget.FrameLayout;

import com.baidu.cloud.bdcloud_rtc.BRTCCloudPlugin;
import com.baidu.cloud.bdcloud_rtc.util.CommonUtil;
import com.baidu.rtc.BaiduRtcRoom;
import com.baidu.rtc.RTCVideoView;

import io.flutter.plugin.common.BinaryMessenger;
import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel;
import io.flutter.plugin.common.MethodChannel.Result;
import io.flutter.plugin.platform.PlatformView;

/**
 * 视频视图
 */
public class BRTCVideoSurfaceView implements PlatformView, MethodChannel.MethodCallHandler {
    private static final String TAG = "[Android] BRTCVideoSurfaceView";

    // BRTCVideoSurfaceView Flutter&原生交互Channel name
    public static final String BRTC_VIDEO_SURFACEVIEW_CHANNEL = "BRTCVideoSurfaceViewChannel";
    public static final String BRTC_VIDEO_LOCAL_VIEW_CHANNEL = "BRTCVideoLocalViewChannel";
    public static final String BRTC_VIDEO_REMOTE_VIEW_CHANNEL = "BRTCVideoRemoteViewChannel";

    private BinaryMessenger messenger;
    private RTCVideoView videoView;
    private MethodChannel mChannel;
    private String type;

    private BaiduRtcRoom baiduRtcRoom;

    /**
     * 初始化工厂信息，此处的域是 PlatformViewFactory
     */
    public BRTCVideoSurfaceView(Context context, BinaryMessenger messenger, int viewId, String type, Object args) {
        this.messenger = messenger;
        this.baiduRtcRoom = BRTCCloudPlugin.getPluginInstance().getBaiduRtcRoom();
        this.type = type;
        videoView = new RTCVideoView(context);
        String flag = BRTC_VIDEO_SURFACEVIEW_CHANNEL;
        mChannel = new MethodChannel(messenger, flag + "_" + viewId);
        mChannel.setMethodCallHandler(this);
    }

    @Override
    public View getView() {
        return videoView;
    }

    @Override
    public void dispose() {
        Log.i(TAG, "dispose...");
        if (videoView != null) {
            videoView.deatach();
            videoView.release();
            videoView.clearImage();
            videoView.removeAllViews();
        }
        if (mChannel != null) {
            mChannel.setMethodCallHandler(null);
        }
        videoView = null;
    }

    @Override
    public void onMethodCall(MethodCall call, Result result) {
        Log.i(TAG, "|method=" + call.method + "|arguments=" + call.arguments);
        switch (call.method) {
            case "setLocalDisplay":
                this.setLocalDisplay(call, result);
                break;
            case "setRemoteDisplay":
                this.setRemoteDisplay(call, result);
                break;
            case "setRemoteDisplayWithUserId":
                this.setRemoteDisplayWithUserId(call, result);
                break;
            case "setLayoutParams":
                this.setLayoutParams(call, result);
                break;
            case "changeSurfaceSize":
                this.changeSurfaceSize(call, result);
                break;
            case "destroyPlatView":
                this.destroyPlatView(call, result);
                break;
            default:
                result.notImplemented();
        }
    }

    private void setLocalDisplay(MethodCall call, Result result) {
        if (baiduRtcRoom != null) {
            baiduRtcRoom.setLocalDisplay(this.videoView);
        }
        result.success(null);
    }

    private void setRemoteDisplay(MethodCall call, Result result) {
        this.videoView.setEnableHardwareScaler(true);
        if (baiduRtcRoom != null) {
            baiduRtcRoom.setRemoteDisplay(this.videoView);
        }
        result.success(null);
    }

    private void setRemoteDisplayWithUserId(MethodCall call, Result result) {
        int userId = CommonUtil.getParam(call, result, "userId");
        this.videoView.setEnableHardwareScaler(true);
        if (baiduRtcRoom != null) {
            baiduRtcRoom.setRemoteDisplay(this.videoView, userId);
        }
        result.success(null);
    }

    /**
     * 设置LayoutParams
     */
    private void setLayoutParams(MethodCall call, Result result) {
        int x = CommonUtil.getParam(call, result, "x");
        int y = CommonUtil.getParam(call, result, "y");
        int width = CommonUtil.getParam(call, result, "width");
        int height = CommonUtil.getParam(call, result, "height");
        FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) this.videoView.getLayoutParams();
        layoutParams.width = FrameLayout.LayoutParams.MATCH_PARENT;
        layoutParams.height = FrameLayout.LayoutParams.MATCH_PARENT;

//        layoutParams.width = width;
//        layoutParams.height = height;
        this.videoView.setLayoutParams(layoutParams);
        result.success(null);
    }

    /**
     * 改变SurfaceSize
     */
    private void changeSurfaceSize(MethodCall call, Result result) {
        int width = CommonUtil.getParam(call, result, "width");
        int height = CommonUtil.getParam(call, result, "height");
        this.videoView.changeSurfaceSize(width, height);
        result.success(null);
    }

    private void destroyPlatView(MethodCall call, Result result) {
//        videoView.deatach();
//        videoView.release();
//        videoView.clearImage();
//        videoView.removeAllViews();
//        mChannel.setMethodCallHandler(null);
//        videoView = null;
    }
}