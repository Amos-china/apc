//
//  BaseCollectionViewController.swift
//  niuzhi
//
//  Created by ovfun on 15/10/27.
//  Copyright © 2015年 ovfun. All rights reserved.
//

import UIKit

open class BaseCollectionViewController: UICollectionViewController,BaseViewControllerProtocol {
    

    override open func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        self.view.endEditing(true)
    }
    
    override open func viewDidLoad() {
        super.viewDidLoad()
//        self.navigationController?.navigationBar.setBackgroundImage(UIImage(), for: .default)
        self.gestureBack(true)
    }

    
    @IBAction open func backButtontClick(){
        
        if (self.navigationController?.children.count ?? 0) > 1{
            
           _ = self.navigationController?.popViewController(animated: true)
        }else {
            
            self .dismiss(animated: true, completion: nil)
        }
    }
    
    deinit {
        print(String(describing: type(of: self)), #function)
    }
    
    
    // 在使用 Container View 时，把子控制器的 didMoveToParentViewController 方法当作 viewDidLoad 事件使用时，有时候会被运行 2 次, 有可能会产生 Bug
    // 此时可以用 viewDidEmbeded 取代 didMoveToParentViewController, viewDidEmbeded 方法只会运行 1 次
    override open func didMove(toParent parent: UIViewController?) {
        super.didMove(toParent: parent)
        if !embeded {
            embeded = true
            viewDidEmbeded()
        }
    }
    fileprivate var embeded = false
    open func viewDidEmbeded() {}
}
