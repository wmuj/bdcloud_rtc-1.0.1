#import "BRTCCloudPlugin.h"
#if __has_include(<bdcloud_rtc/bdcloud_rtc-Swift.h>)
#import <bdcloud_rtc/bdcloud_rtc-Swift.h>
#else
// Support project import fallback if the generated compatibility header
// is not copied when this plugin is created as a library.
// https://forums.swift.org/t/swift-static-libraries-dont-copy-generated-objective-c-header/19816
#import "bdcloud_rtc-Swift.h"
#endif

@implementation BRTCCloudPlugin
+ (void)registerWithRegistrar:(NSObject<FlutterPluginRegistrar>*)registrar {
  [BaiduBRTCCloud registerWithRegistrar:registrar];
}
@end
