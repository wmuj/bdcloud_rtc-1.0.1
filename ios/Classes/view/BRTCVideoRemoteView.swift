import Flutter
import UIKit

/**
 * 视频视图
 */
public class BRTCVideoRemoteView : NSObject,FlutterPlatformView, RTCRemoteVideoViewDelegate{
    
    public func remoteVideoView(_ videoView: RTCRemoteVideoView!, didChangeVideoSize size: CGSize) {
        NSLog("didChangeVideoSize : size width:%f, height:%f", size.width, size.height)
    }
    
    private var type: String
    private var remoteView: RTCRemoteVideoView?
    private var frame: CGRect
    private var mChannel: FlutterMethodChannel?
    private let isMultiPersions = false
    
    init(_ frame : CGRect,_ messager: FlutterBinaryMessenger,_ viewId: Int64,_ type: String, arguments args: Any?) {
        self.frame = frame
        self.type = type
        super.init()
        print("[Swift] BRTCVideoRemoteView init() viewid=", viewId)
        self.mChannel = FlutterMethodChannel(name: "\(BRTCVideoPlatformViewFactory.BRTC_VIDEO_REMOTE_VIEW_CHANNEL)_\(viewId)",
                                             binaryMessenger: messager)
        self.mChannel?.setMethodCallHandler(handle)
        
        self.remoteView = RTCRemoteVideoView(delegate: self)
        
        let x: Int = (args as! [String: Int])["x"]!
        let y: Int = (args as! [String: Int])["y"]!
        let width: Int = (args as! [String: Int])["width"]!
        let height: Int = (args as! [String: Int])["height"]!
        let remoteFrame: CGRect = CGRect(x: x, y: y, width: width, height: height)
        
        self.remoteView!.videoView!.frame = remoteFrame
    }
    
    
    public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        switch call.method {
        case "setLocalDisplay":
            self.setLocalDisplay(call: call, result: result)
            break;
        case "setRemoteDisplay":
            self.setRemoteDisplay(call: call, result: result)
            break;
        case "setRemoteDisplayWithUserId":
            self.setRemoteDisplayWithUserId(call: call, result: result)
            break;
        case "setLayoutParams":
            self.setLayoutParams(call: call, result: result)
            break;
        case "changeSurfaceSize":
            self.changeSurfaceSize(call: call, result: result)
            break;
        case "updateDisplay":
            self.updateDisplay(call: call, result: result)
        case "destroyPlatView":
            destroy()
        default:
            result(FlutterMethodNotImplemented)
        }
    }
    
    public func view() -> UIView {
        weak var rv = self.remoteView
        weak var vv = rv!.videoView
        return vv!
    }
    
    private func destroy() {
        print("[Swift] BRTCVideoRemoteView call destroy")
        remoteView!.videoView.removeFromSuperview()
        if mChannel != nil {
            mChannel?.setMethodCallHandler(nil)
        }
        remoteView = nil
        mChannel = nil
    }
    
    deinit {
        print("[Swift] BRTCVideoRemoteView deinit")
        if mChannel != nil {
            mChannel?.setMethodCallHandler(nil)
        }
    }
    
    public func setLocalDisplay(call: FlutterMethodCall, result: @escaping FlutterResult) {
        result(nil)
    }
    
    public func setRemoteDisplay(call: FlutterMethodCall, result: @escaping FlutterResult) {
        let baiduRtcRoom: BaiduRtcRoomApi = BaiduBRTCCloud.getRtcRoomApi()
        baiduRtcRoom.setRemoteDisplay(self.remoteView)
        result(nil)
    }
    
    public func setRemoteDisplayWithUserId(call: FlutterMethodCall, result: @escaping FlutterResult) {
        if let userId = CommonUtils.getParamByKey(call: call, result: result, param: "userId") as? Int{
            let baiduRtcRoom: BaiduRtcRoomApi = BaiduBRTCCloud.getRtcRoomApi()
            baiduRtcRoom.setRemoteDisplay(self.remoteView, userId: userId)
            result(nil)
        }
    }
    
    public func updateDisplay(call: FlutterMethodCall, result: @escaping FlutterResult) {
        if let userId = CommonUtils.getParamByKey(call: call, result: result, param: "userId") as? NSInteger {
            let baiduRtcRoom: BaiduRtcRoomApi = BaiduBRTCCloud.getRtcRoomApi()
            baiduRtcRoom.updateDisplay(self.remoteView, userId: userId)
            result(nil)
        }
    }
    
    public func setLayoutParams(call: FlutterMethodCall, result: @escaping FlutterResult) {
        if let x = CommonUtils.getParamByKey(call: call, result: result,param: "x") as? Int,
           let y = CommonUtils.getParamByKey(call: call, result: result,param: "y") as? Int,
           let width = CommonUtils.getParamByKey(call: call, result: result,param: "width") as? Int,
           let height = CommonUtils.getParamByKey(call: call, result: result,param: "height") as? Int{
            let cgRect: CGRect = CGRect(x: x, y: y, width: width, height: height)
            self.remoteView?.videoView.frame = cgRect
            result(nil)
        }
    }
    
    func changeSurfaceSize(call: FlutterMethodCall, result: @escaping FlutterResult){
        result(nil)
    }
}
