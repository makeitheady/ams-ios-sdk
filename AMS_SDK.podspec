#
# Be sure to run `pod lib lint AMS-SDK.podspec' to ensure this is a
# valid spec before submitting.
#
# Any lines starting with a # are optional, but their use is encouraged
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html
#

Pod::Spec.new do |s|
  s.name             = 'AMS_SDK'
  s.version          = '0.2.1'
  s.summary          = 'AMS SDK'

# This description is used to generate tags and improve search results.
#   * Think: What does it do? Why did you write it? What is the focus?
#   * Try to keep it short, snappy and to the point.
#   * Write the description between the DESC delimiters below.
#   * Finally, don't worry about the indent, CocoaPods strips it!

  s.description      = <<-DESC
AMS SDK
                       DESC

  s.homepage         = 'https://bitbucket.org/headyio/ams-ios-sdk/overview'
  s.license          = { :type => 'MIT', :file => 'LICENSE' }
  s.author           = { 'Prolific Interactive' => 'info@prolificinteractive.com' }
  s.source           = { :git => 'git@bitbucket.org:headyio/ams-ios-sdk.git', :branch => 'feature/xcode-12' }

  s.ios.deployment_target = '13.0'
  s.swift_version = '5.0'
  # Ship as pre-built binary for obfuscation
  s.vendored_frameworks = 'AMS_SDK.xcframework'

    # YoshiInternal and BellerophonInternal are embedded in the XCFramework
    s.dependency 'Alamofire', '~> 5.2'
    s.dependency 'CryptoSwift', '~> 1.8'
end
