package com.baidu.cloud.bdcloud_rtc.view;

import android.content.Context;

import io.flutter.plugin.common.BinaryMessenger;
import io.flutter.plugin.common.StandardMessageCodec;
import io.flutter.plugin.platform.PlatformView;
import io.flutter.plugin.platform.PlatformViewFactory;

/**
 * 视频视图
 */
public class BRTCVideoFactory extends PlatformViewFactory {

    private BinaryMessenger messenger;
    private String type;

    /**
     * 初始化工厂信息，此处的域是 PlatformViewFactory
     */
    public BRTCVideoFactory(Context context, BinaryMessenger messenger, String type) {
        super(StandardMessageCodec.INSTANCE);
        this.messenger = messenger;
        this.type = type;
    }

    @Override
    public PlatformView create(Context context, int viewId, Object args) {
        BRTCVideoSurfaceView view = new BRTCVideoSurfaceView(context, messenger, viewId, type, args);
        return view;
    }

}
