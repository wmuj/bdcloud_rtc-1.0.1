
import Foundation
#if canImport(zlib)
import zlib
#endif

class BRTCRoomCallback: NSObject, BaiduRtcRoomDelegate {
    
    /**
     * 监听器回调的方法名
     */
    private static let LISTENER_FUNC_NAME = "onBRTCCallback";
    
    private let channel: FlutterMethodChannel;
    
    init(channel: FlutterMethodChannel){
        self.channel = channel;
    }
    /**
     * 调用回调
     *
     * @param delegateType 类型
     * @param params       参数
     */
    func invokeCallback(delegateType: String, params: Any?) {
        var resultParams: [String: Any] = [:];
        resultParams["type"] = delegateType;
        if let p = params {
            resultParams["params"] = p;
        }
        
        let data = try? JSONSerialization.data(withJSONObject: resultParams, options: [])
        let jsonStr = String(data: data!, encoding: String.Encoding.utf8)
        
        self.channel.invokeMethod(BRTCRoomCallback.LISTENER_FUNC_NAME, arguments: jsonStr);
    }
    
    
    func onRoomEventUpdate(_ roomEvents: RtcRoomEvents!) {
        var resultParams: [String: Any] = [:];
        let eventCode: Int = BRTCEventControll.getEventCode(eventType: roomEvents.rtcRoomEventType);
        if(eventCode < 0){
            return;
        }
        resultParams["eventCode"] = eventCode;
        resultParams["data"] = roomEvents?.rtcRoomUserInfo?.userID.intValue;
        invokeCallback(delegateType: "onRoomEventUpdate", params: resultParams);
    }
    
    func onPeerConnectStateUpdate(with type: RtcPeerConnectionType, stats connecStats: Int32) {
        var resultParams: [String: Any] = [:];
        resultParams["connectState"] = connecStats;
        invokeCallback(delegateType: "onPeerConnectStateUpdate", params: resultParams);
    }
    
    func onStreamInfoUpdate(_ rtcStreamInfo: RtcStreamInfo!) {
        var resultParams: [String: Any] = [:];
        resultParams["streamIds"] = [rtcStreamInfo.streamId];
        invokeCallback(delegateType: "onStreamInfoUpdate", params: resultParams);
    }
    
    func onErrorInfoUpdate(_ errorInfo: RtcErrorCodes) {
        var resultParams: [String: Any] = [:];
        resultParams["errorInfo"] = errorInfo.rawValue;
        invokeCallback(delegateType: "onErrorInfoUpdate", params: errorInfo.rawValue as NSObject);
    }
    
    func onEngineStatisticsInfo(_ statistics: [Any]!) {
        var resultParams: [String: Any] = [:];
        resultParams["statistics"] = statistics;
        invokeCallback(delegateType: "onEngineStatisticsInfo", params: resultParams);
    }
    
}
