#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint flutter_avif.podspec` to validate before publishing.
#

`
rm -rf Frameworks/FlutterAvif.xcframework
unzip FlutterAvif.xcframework.zip -d Frameworks/
`

Pod::Spec.new do |s|
  s.name             = 'flutter_avif_ios'
  s.version          = '0.0.1'
  s.summary          = 'A new flutter plugin project.'
  s.description      = <<-DESC
A new flutter plugin project.
                       DESC
  s.homepage         = 'http://example.com'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'Your Company' => 'email@example.com' }
  s.source           = { :path => '.' }
  # Same sources as the Swift Package (flutter_avif_ios/Package.swift).
  s.source_files = 'flutter_avif_ios/Sources/**/*.{swift,h,c}'
  s.public_header_files = 'flutter_avif_ios/Sources/flutter_avif_ios_c/include/**/*.h'
  s.dependency 'Flutter'
  s.platform = :ios, '13.0'

  # Flutter.framework does not contain a i386 slice.
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386' }
  s.vendored_frameworks = 'Frameworks/FlutterAvif.xcframework'
  s.swift_version = '5.0'
end
