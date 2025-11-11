import Flutter


public class BRTCVideoPlatformViewFactory : NSObject,FlutterPlatformViewFactory{
    
    private var message: FlutterBinaryMessenger
    private let type: String
    
    // BRTCVideoRemoteView Flutter&原生iOS交互Channel name
    // type
    public static let BRTC_VIDEO_LOCAL_VIEW_CHANNEL = "BRTCVideoLocalViewChannel"
    public static let BRTC_VIDEO_REMOTE_VIEW_CHANNEL = "BRTCVideoRemoteViewChannel"
    
    init(message : FlutterBinaryMessenger,type: String) {
        print("[Swift] BRTCVideoPlatformViewFactory init() type=", type)
        self.message = message
        self.type = type
    }
    
    deinit {
        print("[Swift] BRTCVideoPlatformViewFactory deinit")
    }
    
    public func createArgsCodec() -> (NSObjectProtocol & FlutterMessageCodec) {
        return FlutterStandardMessageCodec.sharedInstance()
    }
    
    public func create(withFrame frame: CGRect, viewIdentifier viewId: Int64, arguments args: Any?) -> FlutterPlatformView {
        var view: FlutterPlatformView
        
        if type == "local" {
            print("[Swift] BRTCVideoPlatformViewFactory create() local viewid=", viewId)
            view = BRTCVideoLocalView(frame, self.message, viewId, type, arguments: args)
        } else {
            print("[Swift] BRTCVideoPlatformViewFactory create() remote viewid=", viewId)
            view = BRTCVideoRemoteView(frame, self.message, viewId, type, arguments: args)
        }
        weak var vv = view
        return vv!
    }
}
