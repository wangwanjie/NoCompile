#
# NoCompile 客户端的 CocoaPods 描述文件（预编译 xcframework，由发布脚本生成）
#
# 只应在 Debug 配置引入：
#   pod 'NoCompile', :git => 'https://github.com/wangwanjie/NoCompile.git', :tag => 'v0.2.20', :configurations => ['Debug']
#
Pod::Spec.new do |s|
  s.name         = 'NoCompile'
  s.version      = '0.2.20'
  s.summary      = 'iOS / macOS 热重载客户端，支持 C、C++、Objective-C、Swift。'
  s.description  = <<-DESC
    NoCompile 只重新编译改动的文件并注入运行中的 App。本 Pod 是 App 进程内的预编译客户端，
    需配合 NoCompile.app（菜单栏 App）或 nocompile 命令行工具使用。
  DESC
  s.homepage     = 'https://github.com/wangwanjie/NoCompile'
  s.license      = { :type => 'MIT' }
  s.author       = { 'wangwanjie' => 'https://github.com/wangwanjie' }
  s.source       = { :http => 'https://github.com/wangwanjie/NoCompile/releases/download/v0.2.20/NoCompile.xcframework.zip', :type => :zip }

  s.ios.deployment_target  = '15.0'
  s.osx.deployment_target  = '12.0'
  s.tvos.deployment_target = '15.0'

  s.vendored_frameworks = 'NoCompile.xcframework'

  # 热重载必需：让宿主 App 内部的函数调用走符号指针。
  # 该设置只会合并进引入了本 Pod 的那些配置（即 :configurations 指定的 Debug），不会影响 Release。
  s.user_target_xcconfig = {
    'OTHER_LDFLAGS' => '$(inherited) -Xlinker -interposable',
  }
end
