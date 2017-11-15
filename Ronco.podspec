#
# Be sure to run `pod lib lint Ronco.podspec' to ensure this is a
# valid spec before submitting.
#
# Any lines starting with a # are optional, but their use is encouraged
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html
#

Pod::Spec.new do |s|
  s.name             = 'Ronco'
  s.version          = '0.1.0'
  s.summary          = 'A short description of Ronco.'

# This description is used to generate tags and improve search results.
#   * Think: What does it do? Why did you write it? What is the focus?
#   * Try to keep it short, snappy and to the point.
#   * Write the description between the DESC delimiters below.
#   * Finally, don't worry about the indent, CocoaPods strips it!

  s.description      = <<-DESC
TODO: Add long description of the pod here.
                       DESC

  s.homepage         = 'https://github.com/Jonathan Samudio/Ronco'
  # s.screenshots     = 'www.example.com/screenshots_1', 'www.example.com/screenshots_2'
  s.license          = { :type => 'MIT', :file => 'LICENSE' }
  s.author           = { 'Jonathan Samudio' => 'jonathan2457@gmail.com' }
  s.source           = { :git => 'https://github.com/Jonathan Samudio/Ronco.git', :tag => s.version.to_s }
  # s.social_media_url = 'https://twitter.com/<TWITTER_USERNAME>'

  s.ios.deployment_target = '9.0'

  s.source_files = 'Ronco/Ronco/**/*.{swift}'

  # s.resource_bundles = {
  #   'Ronco' => ['Ronco/Assets/*.png']
  # }

    s.dependency 'Yoshi/QAKit', '3.0.0-beta.1'
    s.dependency 'Alamofire', '4.5.1'
    s.dependency 'CryptoSwift', '0.8.0'
    s.dependency 'Bellerophon', '1.0.3'
end
