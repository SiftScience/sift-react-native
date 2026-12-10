require "json"

package = JSON.parse(File.read(File.join(__dir__, "package.json")))

Pod::Spec.new do |s|
  s.name         = "SiftReactNative"
  s.version      = package["version"]
  s.summary      = package["description"]
  s.homepage     = package["homepage"]
  s.license      = package["license"]
  s.authors      = package["author"]

  # The vendored Sift iOS SDK needs iOS 15.0, also when React Native supports lower.
  ios_minimum = [min_ios_version_supported.to_s, "15.0"].max_by { |v| Gem::Version.new(v) }
  s.platforms    = { :ios => ios_minimum }
  s.source       = { :git => "https://github.com/SiftScience/sift-react-native.git", :tag => "#{s.version}" }

  s.source_files = "ios/**/*.{h,m,mm,cpp}"
  s.private_header_files = "ios/**/*.h"

  # Sift iOS SDK sources ship in ios/vendor/sift-ios (version in its VERSION file,
  # bump with scripts/vendor-sift-ios.sh). They compile as part of this pod.
  s.frameworks = "CoreLocation", "CoreMotion", "CoreTelephony"
  s.resource_bundles = { "SiftReactNativePrivacy" => ["ios/vendor/sift-ios/PrivacyInfo.xcprivacy"] }

  install_modules_dependencies(s)
end
