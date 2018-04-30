#
# Be sure to run `pod lib lint AMS-SDK.podspec' to ensure this is a
# valid spec before submitting.
#
# Any lines starting with a # are optional, but their use is encouraged
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html
#

Pod::Spec.new do |s|
  s.name             = 'AMS_SDK'
  s.version          = '0.1.8'
  s.summary          = 'AMS SDK'

# This description is used to generate tags and improve search results.
#   * Think: What does it do? Why did you write it? What is the focus?
#   * Try to keep it short, snappy and to the point.
#   * Write the description between the DESC delimiters below.
#   * Finally, don't worry about the indent, CocoaPods strips it!

  s.description      = <<-DESC
AMS SDK
                       DESC

  s.homepage         = 'https://bitbucket.org/prolificinteractive/ams-sdk/overview'
  s.license          = { :type => 'MIT', :file => 'LICENSE' }
  s.author           = { 'Prolific Interactive' => 'info@prolificinteractive.com' }
  s.source           = { :git => 'git@bitbucket.org:prolificinteractive/ams-sdk.git', :tag => s.version.to_s }

  s.ios.deployment_target = '9.0'
  s.swift_version = '4.1'

  s.source_files = 'AMS-SDK/AMS-SDK/**/*.{swift}'

    s.dependency 'Yoshi/QAKit', '3.0.0-beta.1'
    s.dependency 'Alamofire', '4.5.1'
    s.dependency 'CryptoSwift', '0.8.0'
    s.dependency 'Bellerophon', '1.2.0'
end
