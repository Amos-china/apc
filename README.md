##apc 框架使用说明
swift快速集成开发框架，[API文档](https://coding.net/u/nsp_zyt/p/apc/git/blob/master/apc%20API%E6%96%87%E6%A1%A3.md)

* 本仓库属于私有[仓库](https://git.coding.net/nsp_zyt/apc.git) 非项目组成员无法访问
* 使用前先clone [apc](https://git.coding.net/nsp_zyt/apc.git)到**桌面目录**，然后执行pod install
* 集成项目只需要添加:

```
platform :ios, '8.0'

#消除第三方库的编译警告，在关闭所有第三方库编译警告的时候ReactiveCocoa库会报错，需要单独打开ReactiveCocoa的编译警告
inhibit_all_warnings!

#单独打开一个库的编译警告
#pod 'ReactiveCocoa', '~> 2.1.8', :inhibit_warnings => true

use_frameworks!

#多targets导入pod库'AAAAA', 'BBBBB'为target名
#link_with ['AAAAA', 'BBBBB']

target '***' do
    
    pod 'apc', :git => 'https://git.coding.net/nsp_zyt/apc.git'
    #导入本地的podspec
    #pod 'xxx', :podspec => '~/Desktop/xxx.podspec'
    #单独导入一个模块
    #pod 'apc/Banner', :podspec => '~/Desktop/xxx.podspec'

end
```
*	注意swift库需要加

```
use_frameworks!
```

* 注意各自在自己的分支下提交代码，通过审查的代码合并到主分支，发布到podspecs。发布的每一个版本需要备注好更新内容和API文档

* 常用命令

```
//安装pod库
pod install --verbose --no-repo-update 
//更新pod库
pod update --verbose --no-repo-update

//验证podspec文件
pod lib lint --verbose
//提交更新podspec文件到Specs（私有）仓库，每次更新需要打上tag
pod repo push Specs apc.podspec --verbose
//查看更新版本列表
cd ~/.cocoapods/repos/Specs/apc/
//删除Specs仓库
pod repo remove Specs

//打标签
git tag '0.0.2'
git push --tags
```

* podspec[制作参考](http://my.oschina.net/u/727843/blog/392784)

