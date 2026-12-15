Pod::Spec.new do |s|

s.name         = "apcRefresh"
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
s.source_files = 'Refresh/**/*.swift'

end
