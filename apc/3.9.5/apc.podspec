
Pod::Spec.new do |s|

  s.name         = "apc"
  s.version      = "3.9.5"
  s.summary      = "swift 快速开发框架"
  s.license      = 'MIT'
  s.author       = { "zytabcd123" => "495590092@qq.com" }
  s.ios.deployment_target     = '9.0'

  s.requires_arc = true
  s.homepage     = "https://git.coding.net/nsp_zyt/apc.git"
  s.source       = { :git => "https://git.coding.net/nsp_zyt/apc.git", :tag => s.version }

  s.swift_version = '4.2'
  s.frameworks = 'UIKit','Foundation'
  s.dependency 'RxSwift'
  s.dependency 'RxCocoa'
  s.dependency 'SnapKit'
  s.dependency 'SDWebImage'
  s.default_subspec =  'HUD', 'Kit' , 'Refresh', 'Banner', 'Json', 'Widget', 'Photo'
  
    s.subspec 'HUD' do |ss|
        ss.public_header_files = 'HUD/**/*.h'
        ss.source_files  = 'Bridging-Header.h', 'HUD/**/*.{h,m,swift}'
    end

    s.subspec 'Kit' do |ss|
        ss.source_files = 'Kit/**/*.swift', 'Foundation/**/*.swift', 'Rx/**/*.swift', 'Tools/**/*.swift', 'Base/**/*.swift'
    end

    s.subspec 'Json' do |ss|
        ss.source_files = 'Json/**/*.swift'
    end

    s.subspec 'Widget' do |ss|
        ss.dependency 'apc/Kit'
        ss.source_files = 'Widget/**/*.swift'
    end

    s.subspec 'Refresh' do |ss|
        ss.dependency 'apc/Kit'
        ss.dependency 'apc/HUD'
        ss.source_files = 'Refresh/**/*.swift'
    end

    s.subspec 'Banner' do |ss|
        ss.dependency 'apc/Kit'
        ss.source_files = 'Banner/**/*.swift'
    end
    
    s.subspec 'Photo' do |ss|
        ss.dependency 'apc/Kit'
        ss.dependency 'apc/HUD'
        ss.source_files = 'Photo/**/*.swift'
        ss.resource_bundles = { 'Photo' => 'Photo/**/*.{png,storyboard}'}
    end
    

end
