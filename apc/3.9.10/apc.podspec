
Pod::Spec.new do |s|

  s.name         = "apc"
  s.version      = "3.9.10"
  s.summary      = "swift 快速开发框架"
  s.license      = 'MIT'
  s.author       = { "zytabcd123" => "495590092@qq.com" }
  s.ios.deployment_target     = '9.0'

  s.requires_arc = true
  s.homepage     = "https://git.coding.net/nsp_zyt/apc.git"
  s.source       = { :git => "https://git.coding.net/nsp_zyt/apc.git", :tag => s.version }

  s.swift_version = '4.2'
  s.dependency 'RxSwift'
  s.dependency 'RxCocoa'
  s.dependency 'SnapKit'
  s.public_header_files = 'HUD/**/*.h'
  s.source_files = 'Kit/**/*.swift', 'Foundation/**/*.swift', 'Rx/**/*.swift', 'Tools/**/*.swift', 'Base/**/*.swift', 'Bridging-Header.h', 'HUD/**/*.{h,m,swift}'


end
