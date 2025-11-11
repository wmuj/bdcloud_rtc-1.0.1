import Flutter

public class CommonUtils{
    /**
     * 获得参数，不存在则中断
     */
    public static func getParamByKey(call: FlutterMethodCall, result: @escaping FlutterResult, param : String) -> Any? {
        let value = (call.arguments as! [String:Any])[param];
        
        if value == nil{
            result(
                FlutterError(code: "-1001",  message: "Error",details: "Can not find `\(param)`")
            );
        }
        
        return value
    }
    
    /**
     * 获得参数，不存在返回nil
     */
    public static func getParamByKeyCanBeNull(call: FlutterMethodCall, result: @escaping FlutterResult, param : String) -> Any? {
        let value = (call.arguments as! [String:Any])[param];
        
        if value is NSNull || value == nil {
            return nil
        }
        
        return value
    }
    
    static func bd_log_info(file: String = #file,
                             line: Int = #line,
                             function: String = #function,
                             content: String) {
        print("BD_LOG_INFO ",file + ":\(line): " + function, content)
    }
    
    static func bd_log_error(file: String = #file,
                              line: Int = #line,
                              function: String = #function,
                              content: String) {
        print("BD_LOG_ERROR ",file + ":\(line): " + function, content)
    }
    
    
    static func logFlutterMethodCall(_ call: FlutterMethodCall) {
        let noAgrs = {
            CommonUtils.bd_log_info(content: "method=\(call.method)|arguments: nil")
        }
        
        if let args = call.arguments as? Dictionary<String, Any> {
            var argsInfo = ""
            for paramter in args.keys {
                if let value = args[paramter] {
                    argsInfo.append("\(paramter):\(value), ")
                }
            }
            if argsInfo.count > 0 {
                bd_log_info(content: "method=\(call.method)|arguments: {\(String(describing: argsInfo.cString(using: .utf8)))}")
            } else {
                noAgrs()
            }
        } else {
            noAgrs()
        }
    }
    
    static func logError(call: FlutterMethodCall, errCode: Int, errMsg: String) {
        let noAgrs = {
            CommonUtils.bd_log_error(content: "method=\(call.method)|arguments=nil|error={errCode: \(errCode), errMsg: \(errMsg)}")
        }
        
        if let args = call.arguments as? Dictionary<String, Any> {
            var argsInfo = ""
            for paramter in args.keys {
                if let value = args[paramter] {
                    argsInfo.append("\(paramter):\(value), ")
                }
            }
            if argsInfo.count > 0 {
                bd_log_error(content: "method=\(call.method)|arguments={\(String(describing: argsInfo.cString(using: .utf8)))}|error={errCode: \(errCode), errMsg: \(errMsg)}")
            } else {
                noAgrs()
            }
        } else {
            noAgrs()
        }
    }
}
