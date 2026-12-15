# apc API文档

##	HUD
        HUD.showInKeyWindow()
        HUD.showInKeyWindow(.Indeterminate, title: "加载中", delayHide: 2)
        HUD.showInView(self.view)
        HUD.showInView(self.view, mode: .Text, title: "注册失败", delayHide: 2)
        
        //UIViewController
        showHUD()
        showHUD(.Text, title: "", delayHide: 2)
        //UIView
        showHUD()
        showHUD(.Text, title: "", delayHide: 2)

##	ZHDate	时间处理方法

        //倒计时函数
        timer(10) { (time, fomatTime) -> () in
            
            print("还剩下\(time)秒  格式化时间：\(fomatTime)")
        }
        
        //时间格式化成刚刚、n（分钟，小时，天，年）前
        //传入NSDate,NSTimeInterval,yyyy_MM_dd_HH_mm_ss字符串格式
        D.timeSmartFormat(<#T##time: T?##T?#>)
        
        //传入NSDate,NSTimeInterval,yyyy_MM_dd_HH_mm_ss字符串格式
        D.timeFormat(<#T##date: T?##T?#>, style: <#T##D.FormateStyle#>)

        //yyyy_MM_dd_HH_mm_ss格式的字符串转时间戳
        D.timeInterval(<#T##time: String?##String?#>)
        
        //获取当前时间，传入想要返回的时间格式
        D.currentTime(<#T##style: D.FormateStyle##D.FormateStyle#>)
        
        //获取当前时间戳
        D.currentTimeInterval()

![](media/14575926919990/14575987654715.jpg)


## BNFilter		[筛选组件](https://github.com/beeth0ven/BNFilter)

```
pod 'BNFilter'
```

[TOC]

