//
//  BaseNavViewController.swift
//  
//
//  Created by ZhangYuting on 15/7/8.
//
//

import UIKit

open class BaseNavViewController: UINavigationController {
    
    
    override open func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
    deinit {
        print(String(describing: type(of: self)), #function)
    }
    
//    open override var preferredStatusBarStyle: UIStatusBarStyle {
//        
//        return .lightContent
//    }
}
