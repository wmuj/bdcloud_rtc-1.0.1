#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint bdcloud_rtc.podspec` to validate before publishing.
#
Pod::Spec.new do |s|
  s.name             = 'bdcloud_rtc'
  s.version          = '1.0.0'
  s.summary          = '百度云实时音视频插件'
  s.description      = <<-DESC
A new Flutter plugin.
                       DESC
  s.homepage         = 'http://example.com'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'xx' => 'xx@baidu.com' }
  s.source           = { :path => '.' }
  s.source_files = 'Classes/**/*'
  s.dependency 'Flutter'
  s.platform = :ios, '9.0'

  # Flutter.framework does not contain a i386 slice. remove i386 device
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386' }
  s.swift_version = '5.0'

  # 启用静态库
  s.static_framework = true

  # 资源导入
  s.vendored_frameworks = '**/*.framework'
  # s.frameworks = 'xxx' #依赖xxx庫，会添加到插件项目 Frameworks and Libraries中

  s.public_header_files = 'Classes/**/*.h'
end
