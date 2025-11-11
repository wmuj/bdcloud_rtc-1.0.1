
import Foundation
#if canImport(zlib)
import zlib
#endif

class BRTCEventControll {
    
    enum BRtcEvents {
        /**
         * setup / attach 信令返回成功，表示加入房间成功
         */
        public static let BRTC_ROOM_EVENT_LOGIN_OK = 100;
        /**
         * websocket 连接超时
         */
        public static let BRTC_ROOM_EVENT_LOGIN_TIMEOUT = 101;
        
        /**
         * websocket onFailure 错误，建议退出重连
         */
        public static let BRTC_ROOM_EVENT_LOGIN_ERROR = 102;
        
        /**
         * websocket onFailure 错误，建议退出重连
         */
        public static let BRTC_ROOM_EVENT_WS_CONNECTION_ERROR = 103;
        
        /**
         * 信令用户加入
         */
        public static let BRTC_ROOM_EVENT_REMOTE_COMING = 104;
        
        /**
         * 信令用户离开
         */
        public static let BRTC_ROOM_EVENT_REMOTE_LEAVING = 105;
        
        /**
         * 远端视频到达
         */
        public static let BRTC_ROOM_EVENT_REMOTE_RENDERING = 106;
        
        /**
         * 远端视频离开
         */
        public static let BRTC_ROOM_EVENT_REMOTE_GONE = 107;
        
        /**
         * 远端音频流到达，和信令用户加入对应
         */
        public static let BRTC_ROOM_EVENT_REMOTE_AUDIO_ARRIVED = 108;
        
        /**
         * 信令 远端音频流离开
         */
        public static let BRTC_ROOM_EVENT_REMOTE_AUDIO_REMOVED = 109;
        
        /**
         * 房间被解散信令回调
         */
        public static let BRTC_ROOM_EVENTS_DISBAND_ROOM = 112;
        
        /**
         * 被禁言用户信令回调
         */
        public static let BRTC_ROOM_EVENTS_SOMEBODY_SHUTUPED = 113;
        
        /**
         * 解禁用户 信令回调
         */
        public static let BRTC_ROOM_EVENTS_SOMEBODY_DISSHUTUPED = 114;
        
        /**
         * 错误用户被踢 / 收到被踢的人信令回调
         */
        public static let BRTC_ROOM_EVENTS_SOMEBODY_KICKOFFED = 115;
        
        /**
         * 动态转推 信令成功回调事件
         */
        public static let BRTC_ROOM_EVENTS_LIVE_PUBLISH_SUCCESS = 116;
        
        /**
         * 动态转推信令失败回调事件
         */
        public static let BRTC_ROOM_EVENTS_LIVE_PUBLISH_FAIL = 117;
        
        /**
         * 动态转推中断 信令事件
         */
        public static let BRTC_ROOM_EVENTS_LIVE_INTRERRUPT = 118;
        
        public static let BRTC_ROOM_EVENTS_START_MEDIA_RELAY_SUCCESS = 119;
        public static let BRTC_ROOM_EVENTS_START_MEDIA_RELAY_FAIL = 120;
        public static let BRTC_ROOM_EVENTS_STOP_MEDIA_RELAY_SUCCESS = 121;
        public static let BRTC_ROOM_EVENTS_STOP_MEDIA_RELAY_FAIL = 122;
        
        public static let BRTC_ROOM_EVENT_AVAILABLE_SEND_BITRATE = 200;
        
        /**
         * data is lost * 1000 / send packet
         */
        public static let BRTC_ROOM_EVENT_AVAILABLE_SEND_PACKET_LOSS = 201;
        public static let BRTC_ROOM_EVENT_STATS_UPDATED = 202;
        
        public static let BRTC_ROOM_EVENT_ON_USER_JOINED_ROOM = 300;
        public static let BRTC_ROOM_EVENT_ON_USER_LEAVING_ROOM = 301;
        public static let BRTC_ROOM_EVENT_ON_USER_MESSAGE = 302;
        public static let BRTC_ROOM_EVENT_ON_USER_ATTRIBUTE = 303;
        
        /**
         * .so later downloading and loading error codes.
         */
        public static let BRTC_ROOM_SO_LATER_DOWNLOADING_FAIL = 400;
        public static let BRTC_ROOM_SO_LATER_LOADING_FAIL = 401;
        public static let BRTC_ROOM_USERID_ALREADY_EXIST_ERROR = 436;
        public static let BRTC_ROOM_SERVER_KEEPALIVE_TIMEOUT_ERROR = 402;
        
        /**
         * signal message error
         */
        public static let BRTC_ROOM_SERVER_SIGNAL_ERROR = 403;
        
        public static let BRTC_ROOM_SIGNAL_SENT_TIMEOUT_ERROR = 404
        
        /**
         * 人数达到上限/订阅者人数上限，业务处理
         */
        public static let BRTC_ROOM_EVENTS_EXCEED_SUBSCRIBERS_LIMIT_ERROR = 449;
        
        /**
         * 发布者人数上限，业务处理
         */
        public static let BRTC_ROOM_EVENTS_EXCEED_PUBLISHERS_LIMIT_ERROR = 450;
        
        /**
         * 参数错误，业务自己处理
         */
        public static let BRTC_ROOM_EVENTS_PUBLISHER_PARAMS_INCORRECT_ERROR = 451;
        
        /**
         * 用户不存在，业务需要重连，整个重连
         */
        public static let BRTC_ROOM_EVENTS_PUBLISHER_USER_NOT_EXISTS_ERROR = 452;
        public static let BRTC_ROOM_EVENTS_SUBSCRIBER_USER_NOT_EXISTS_ERROR = 454;
        
        /**
         * 重复推流，上报业务无需处理
         */
        public static let BRTC_ROOM_EVENTS_PUBLISHER_REPEAT_PUBLISH_ERROR = 453;
        public static let BRTC_ROOM_EVENTS_SUBSCRIBER_PARAMS_INCORRECT_ERROR = 455;
        public static let BRTC_ROOM_EVENTS_REPEAT_SUBSCRIBE_ERROR = 456;
        
        public static let BRTC_ROOM_EVENTS_UNSUBSCRIBE_USER_NOT_EXISTS_ERROR = 457;
        public static let BRTC_ROOM_EVENTS_UNSUBSCRIBE_PARAMS_INCORRECT_ERROR = 458;
        public static let BRTC_ROOM_EVENTS_UNSUBSCRIBE_USER_NOT_SUBSCRIBED_ERROR = 459;
        
        /**
         * 用户状态错误，业务处理，需重新订阅
         */
        public static let BRTC_ROOM_EVENTS_SUBSCRIBER_USER_STATE_ERROR = 460;
        public static let BRTC_ROOM_EVENTS_UNPUBLISH_USER_NOT_EXISTS_ERROR = 461;
        
        /**
         * video dimension
         */
        public static let BRTC_ROOM_EVENT_REMOTE_VIDEO_SIZE_CHANGE = 500;
        
        // external renderer error
        // surface has be created by existed user
        public static let BRTC_ROOM_SET_EXTERNAL_SURFACE_ERROR = 600;
        
        public static let BRTC_ROOM_PEER_CONNECTION_ERROR = 10000;
        public static let BRTC_ROOM_CONNECTION_CLOSED = 20000;
        public static let BRTC_ROOM_SUBSCRIBE_USER_STREAM_LEAVE = 30000;
        public static let BRTC_ROOM_CAPTURE_AUDIO_ERROR = 40000;
        
        // 远端用渲染事件
        public static let BRTC_ROOM_REMOTE_USER_RENDER = 50000

        
        /**
         * webrtcup 信令
         */
        public static let BRTC_STATE_STREAM_UP = 2000;
        
        /**
         * media 信令
         */
        public static let BRTC_STATE_SENDING_MEDIA_OK = 2001;
        
        /**
         * media 信令失败
         */
        public static let BRTC_STATE_SENDING_MEDIA_FAILED = 2002;
        
        /**
         * ice fail / hangup 信令
         */
        public static let BRTC_STATE_STREAM_DOWN = 2003;
        
        /**
         * ice connnected
         */
        public static let BRTC_STATE_ICE_CONNECTED = 2004;
        
        /**
         * ice dis connnected
         */
        public static let BRTC_STATE_ICE_DISCONNECTED = 2005;
        
        /**
         * 退出房间，关闭stream
         */
        public static let BRTC_STATE_STREAM_CLOSED = 2008;
        
        public static let BRTC_STATE_PUBLISHER_STREAM_DOWN = 2006;
        public static let BRTC_STATE_SUBSCRIBER_STREAM_DOWN = 2007;
        
        public static let BRTC_STATE_STREAM_SLOW_LINK_LEVEL0 = 2100;
        public static let BRTC_STATE_STREAM_SLOW_LINK_LEVEL1 = 2101;
        public static let BRTC_STATE_STREAM_SLOW_LINK_LEVEL2 = 2102;
        public static let BRTC_STATE_STREAM_SLOW_LINK_LEVEL3 = 2103;
        public static let BRTC_STATE_STREAM_SLOW_LINK_LEVEL4 = 2104;
        public static let BRTC_STATE_STREAM_SLOW_LINK_LEVEL5 = 2105;
        public static let BRTC_STATE_STREAM_SLOW_LINK_LEVEL6 = 2106;
        public static let BRTC_STATE_STREAM_SLOW_LINK_LEVEL7 = 2107;
        public static let BRTC_STATE_STREAM_SLOW_LINK_LEVEL8 = 2108;
        public static let BRTC_STATE_STREAM_SLOW_LINK_LEVEL9 = 2109;
        
    }
    
    public static func getEventCode(eventType : RtcRoomEventType) -> Int{
        var eventCode = -1;
        switch(eventType){
        case RtcRoomEventType.RTC_ROOM_EVENTS_ROOM_CREATED:
            eventCode = -1;
            break;
            
        case RtcRoomEventType.RTC_ROOM_EVENTS_ROOM_JOINED:
            eventCode = BRtcEvents.BRTC_ROOM_EVENT_LOGIN_OK;
            break;
            
        case RtcRoomEventType.RTC_ROOM_EVENTS_USER_JOINED:
            eventCode = BRtcEvents.BRTC_ROOM_EVENT_REMOTE_COMING;
            break;
            
        case RtcRoomEventType.RTC_ROOM_EVENTS_USER_LEAVING:
            eventCode = BRtcEvents.BRTC_ROOM_EVENT_REMOTE_LEAVING;
            break;
            
        case RtcRoomEventType.RTC_ROOM_EVENTS_RECEIVED_HANGUP:
            eventCode = BRtcEvents.BRTC_STATE_STREAM_DOWN;
            break;
            
        case RtcRoomEventType.RTC_ROOM_EVENTS_RECEIVED_TIMEOUT:
            // keep alive timeout
            eventCode = BRtcEvents.BRTC_ROOM_SERVER_KEEPALIVE_TIMEOUT_ERROR;
            break;
            
        case RtcRoomEventType.RTC_ROOM_EVENTS_SENT_TIMEOUT:
            eventCode = BRtcEvents.BRTC_ROOM_SIGNAL_SENT_TIMEOUT_ERROR
            break;
        case RtcRoomEventType.RTC_ROOM_EVENTS_SENDING_MEDIA_OK:
            // media 信令
            eventCode = BRtcEvents.BRTC_STATE_SENDING_MEDIA_OK;
            break;
        case RtcRoomEventType.RTC_ROOM_EVENTS_REMOTE_RENDERING:
            eventCode = BRtcEvents.BRTC_ROOM_EVENT_REMOTE_RENDERING
            
        case RtcRoomEventType.RTC_ROOM_EVENTS_REMOTE_RENDER_STEPS:
            eventCode = BRtcEvents.BRTC_ROOM_REMOTE_USER_RENDER
            
        case RtcRoomEventType.RTC_ROOM_EVENTS_SENDING_MEDIA_FAILED:
            eventCode = BRtcEvents.BRTC_STATE_SENDING_MEDIA_FAILED;
            break;
            
        case RtcRoomEventType.RTC_ROOM_EVENTS_PUBLISHE_STREAMING_ERROR:
            eventCode = BRtcEvents.BRTC_STATE_PUBLISHER_STREAM_DOWN;
            break;
            
        case RtcRoomEventType.RTC_ROOM_EVENTS_USEREVENTS_USER_JOINED :
            eventCode = BRtcEvents.BRTC_ROOM_EVENT_ON_USER_JOINED_ROOM;
            break;
            
        case RtcRoomEventType.RTC_ROOM_EVENTS_USEREVENTS_USER_LEAVING:
            eventCode = BRtcEvents.BRTC_ROOM_EVENT_ON_USER_LEAVING_ROOM;
            break;
            
        case RtcRoomEventType.RTC_ROOM_EVENTS_DISBAND_ROOM :
            eventCode = BRtcEvents.BRTC_ROOM_EVENTS_DISBAND_ROOM;
            break;
            
        case RtcRoomEventType.RTC_ROOM_EVENTS_SOMEBODY_SHUTUPED :
            eventCode = BRtcEvents.BRTC_ROOM_EVENTS_SOMEBODY_SHUTUPED;
            break;
            
        case RtcRoomEventType.RTC_ROOM_EVENTS_SOMEBODY_DISSHUTUPED :
            eventCode = BRtcEvents.BRTC_ROOM_EVENTS_SOMEBODY_DISSHUTUPED;
            break;
            
        case RtcRoomEventType.RTC_ROOM_EVENTS_SOMEBODY_KICKOFFED :
            eventCode = BRtcEvents.BRTC_ROOM_EVENTS_SOMEBODY_KICKOFFED;
            break;
            
        case RtcRoomEventType.RTC_ROOM_EVENTS_LIVE_PUBLISH_SUCCESS :
            eventCode = BRtcEvents.BRTC_ROOM_EVENTS_LIVE_PUBLISH_SUCCESS;
            break;
            
        case RtcRoomEventType.RTC_ROOM_EVENTS_LIVE_PUBLISH_FAIL :
            eventCode = BRtcEvents.BRTC_ROOM_EVENTS_LIVE_PUBLISH_FAIL;
            break;
            
        case RtcRoomEventType.RTC_ROOM_EVENTS_LIVE_INTRERRUPT :
            eventCode = BRtcEvents.BRTC_ROOM_EVENTS_LIVE_INTRERRUPT;
            break;
            
        case RtcRoomEventType.RTC_ROOM_EVENTS_START_MEDIA_RELAY_SUCCESS :
            eventCode = BRtcEvents.BRTC_ROOM_EVENTS_START_MEDIA_RELAY_SUCCESS;
            break;
            
        case RtcRoomEventType.RTC_ROOM_EVENTS_START_MEDIA_RELAY_FAIL :
            eventCode = BRtcEvents.BRTC_ROOM_EVENTS_START_MEDIA_RELAY_FAIL;
            break;
            
        case RtcRoomEventType.RTC_ROOM_EVENTS_STOP_MEDIA_RELAY_SUCCESS :
            eventCode = BRtcEvents.BRTC_ROOM_EVENTS_STOP_MEDIA_RELAY_SUCCESS;
            break;
            
        case RtcRoomEventType.RTC_ROOM_EVENTS_STOP_MEDIA_RELAY_FAIL :
            eventCode = BRtcEvents.BRTC_ROOM_EVENTS_STOP_MEDIA_RELAY_FAIL;
            break;
            
        case RtcRoomEventType.RTC_ROOM_EVENTS_OTHERS:
            // iOS not impl
            break;
            
        case RtcRoomEventType.RTC_ROOM_EVENTS_SUBSRIBE_DUPLICATE_FAIL:
            // Android not impl
            break;
            
        case RtcRoomEventType.RTC_ROOM_EVENTS_UNSUBSRIBE_DUPLICATE_FAIL:
            // Android not impl 
            break;
            
        case RtcRoomEventType.RTC_ROOM_EVENTS_PUBLISH_STREAMING_RESULT:
            // Android not impl
            break;
            
        case RtcRoomEventType.RTC_ROOM_EVENTS_REMOTE_PUBLISH_STOP:
            eventCode = BRtcEvents.BRTC_ROOM_EVENT_REMOTE_LEAVING;
            break;
            
        case RtcRoomEventType.RTC_ROOM_EVENTS_AUDIO_CAPTURE_ERROR :
            eventCode = BRtcEvents.BRTC_ROOM_CAPTURE_AUDIO_ERROR;
            break;
            
        case RtcRoomEventType.RTC_ROOM_EVENTS_AUDIO_CONFIGURATION_ERROR :
            eventCode = BRtcEvents.BRTC_ROOM_CAPTURE_AUDIO_ERROR;
            break;
        default:
            eventCode = -1;
            break;
        }
        return eventCode;
    }
    
}
