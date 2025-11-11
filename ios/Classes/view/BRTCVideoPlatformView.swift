import Flutter
import UIKit

/**
 * 视频视图
 */
public class BRTCVideoLocalView : NSObject,FlutterPlatformView{
    
    private var localView: RTCLocalVideoView?
    private var mChannel: FlutterMethodChannel?
    private let isMultiPersions = false
    
    init(_ frame : CGRect,_ messager: FlutterBinaryMessenger,_ viewId: Int64,_ type: String, arguments args: Any?) {
        super.init()
        print("[Swift] BRTCVideoLocalView init() viewid=", viewId)
        
        self.localView = RTCLocalVideoView(delegate: nil)
        
        let x: Int = (args as! [String: Int])["x"]!
        
        let y: Int = (args as! [String: Int])["y"]!
        let width: Int = (args as! [String: Int])["width"]!
        let height: Int = (args as! [String: Int])["height"]!
        
        let localVideoFrame: CGRect = CGRect(x: x, y: y, width: width, height: height)
        self.localView!.videoView.frame = localVideoFrame
        
        self.mChannel = FlutterMethodChannel(name: "\(BRTCVideoPlatformViewFactory.BRTC_VIDEO_LOCAL_VIEW_CHANNEL)_\(viewId)",
                                             binaryMessenger: messager)
        self.mChannel?.setMethodCallHandler(handle)
    }
    
    public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        switch call.method {
        case "setLocalDisplay":
            setLocalDisplay(call: call, result: result)
            break;
        case "setRemoteDisplay":
            setRemoteDisplay(call: call, result: result)
            break;
        case "setRemoteDisplayWithUserId":
            setRemoteDisplayWithUserId(call: call, result: result)
            break;
        case "setLayoutParams":
            setLayoutParams(call: call, result: result)
            break;
        case "changeSurfaceSize":
            changeSurfaceSize(call: call, result: result)
            break;
        case "destroyPlatView":
            destroy()
        default:
            result(FlutterMethodNotImplemented)
        }
    }
    
    public func view() -> UIView {
        weak var lv = self.localView
        weak var vv = lv!.videoView
        return vv!
    }
    
    private func destroy() {
        print("[Swift] BRTCVideoLocalView destroy")
        localView!.videoView.removeFromSuperview()
        if mChannel != nil {
            mChannel?.setMethodCallHandler(nil)
        }
        localView!.videoView = nil
        localView = nil
        mChannel = nil
    }
    
    deinit {
        print("[Swift] BRTCVideoLocalView deinit")
        if mChannel != nil {
            mChannel?.setMethodCallHandler(nil)
        }
    }
    
    public func setLocalDisplay(call: FlutterMethodCall, result: @escaping FlutterResult) {
        let baiduRtcRoom: BaiduRtcRoomApi = BaiduBRTCCloud.getRtcRoomApi()
        baiduRtcRoom.setLocalDisplay(self.localView)
        result(nil)
    }
    
    public func setRemoteDisplay(call: FlutterMethodCall, result: @escaping FlutterResult) {
        result(nil)
    }
    
    public func setRemoteDisplayWithUserId(call: FlutterMethodCall, result: @escaping FlutterResult) {
        result(nil)
    }
    
    public func setLayoutParams(call: FlutterMethodCall, result: @escaping FlutterResult) {
        if let x = CommonUtils.getParamByKey(call: call, result: result,param: "x") as? Int,
           let y = CommonUtils.getParamByKey(call: call, result: result,param: "y") as? Int,
           let width = CommonUtils.getParamByKey(call: call, result: result,param: "width") as? Int,
           let height = CommonUtils.getParamByKey(call: call, result: result,param: "height") as? Int{
            let cgRect: CGRect = CGRect(x: x, y: y, width: width, height: height)
            self.localView?.videoView.frame = cgRect
            result(nil)
        }
    }
    
    func changeSurfaceSize(call: FlutterMethodCall, result: @escaping FlutterResult){
        result(nil)
    }
}
