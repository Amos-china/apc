# apc 处理错误

首先声明一个需要处理的错误集，

这里以网络请求为例：

```swift
enum MyError: ErrorType {
    case loginRequired // 
    case invalidToken
    case massage(String)
}
```

然后在处理网络请求回调时，

将服务器返回的错误转换成我们申明的错误：

```swift
    func request(success success: Json -> Void, failure: ((ErrorType) -> Void)? = nil) -> NSURLSessionTask? {
        
        func handleResult(result: Result) {
            switch result {
            case let .PaseDic(.Succeed(json)):
                success(json)
                
            case let .PaseDic(.Failed(code: code, msg: msg)):
                
                switch code {
                case 100:
                    failure?(MyError.loginRequired)
                    
                case 103:
                    failure?(MyError.invalidToken)
                    
                default:
                    let msg = msg ?? DefaultErrorMessage
                    failure?(MyError.massage(msg))
                }
                
                
            default:
                failure?(MyError.massage(DefaultErrorMessage))
                
            }
        }
        
        switch method {
        case .Get:
            return Request.get(api, params: params, completionBlock: handleResult)
        case .Post:
            return Request.post(api, params: params, completionBlock: handleResult)
        }
    }
```

然后，给控制器一个默认处理错误的方法，

当错误类型为 `MyError.massage` 时就用 HUD 显示出来：

```swift
protocol ErrorHandlerType {
    func handleError(error: ErrorType)
}

extension UIViewController: ErrorHandlerType {}

extension ErrorHandlerType {
    func handleError(error: ErrorType) {
        guard let myError = error as? MyError else { return }
        switch myError {
        case .loginRequired, .invalidToken: break
        case .massage(let message):
            HUD.showInKeyWindow(.Text, title: message, delayHide: 1.5)
        }
    }
}

```

在控制器中直接调用该方法：


```swift
class AddOrderViewController: BaseViewController {
    ...
    private func getDataInBackground() {
		....
	    YanYiServer.Order.OrderDetail(id: goodsId, count: 1).request(
              success: { json in self.order = OrderModel.parse(json) },
              failure: { error in self.handleError(error) }
        )
        ....
    }
    ...
}
```

他默认就会将错误信息用 HUD 显示出来，

如果需要一些自定义操作,只需要复写协议 `ErrorHandlerType` 的 `handleError` 方法：


```swift
extension AddOrderViewController {
    
    func handleError(error: ErrorType) {
        guard let myError = error as? MyError else { return }
        switch myError {
        case .loginRequired:
           requestLogin()  // 自定义内容
        case.invalidToken:
            break
        case .massage(let message):
            HUD.showInKeyWindow(.Text, title: message, delayHide: 1.5)
        }
    }
}
```

这就是处理错误的基本流程.

想要了解更多，这里有一个介绍如何在 Swift 里面处理 Error 的演讲，

介绍的非常全面 [Error Handling In Swift!](https://realm.io/news/tryswift-yuta-koshizawa-error-handling-swift/)

