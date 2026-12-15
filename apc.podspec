
Pod::Spec.new do |s|

  s.name         = "apc"
  s.version      = "5.15"
  s.summary      = "swift 快速开发框架"
  s.license      = 'MIT'
  s.author       = { "zytabcd123" => "495590092@qq.com" }
  s.ios.deployment_target     = '10.0'

  s.requires_arc = true
  s.homepage     = "https://git.coding.net/nsp_zyt/apc.git"
  s.source       = { :git => "https://git.coding.net/nsp_zyt/apc.git", :tag => s.version }

  s.swift_version = '5.0'
  s.dependency 'RxSwift'
  s.dependency 'RxCocoa'
  s.dependency 'SnapKit'
  s.dependency 'SDWebImage'
  s.public_header_files = 'HUD/**/*.h'
  s.resources = ['Photo/**/*.{png,storyboard}']
  s.source_files = 'Kit/**/*.swift', 
                   'Foundation/**/*.swift', 
                   'Rx/**/*.swift', 
                   'Tools/**/*.swift', 
                   'Base/**/*.swift', 
                   'Widget/**/*.swift',
                   'Bridging-Header.h', 
                   'Photo/**/*.swift',
                   'Json/**/*.swift',
                   'Banner/**/*.swift',
                   'Refresh/**/*.swift',
                   'HUD/**/*.{h,m,swift}'


end
