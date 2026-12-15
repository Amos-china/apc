//
//  BaseVcProtocol.swift
//  Education
//
//  Created by ovfun on 15/12/10.
//  Copyright © 2015年 牛至网. All rights reserved.
//

import Foundation
import UIKit

public protocol BaseViewControllerProtocol: UIGestureRecognizerDelegate {
    
    func gestureBack(_ open: Bool)
}

extension BaseViewControllerProtocol where Self: UIViewController {

    public func gestureBack(_ open: Bool) {
    
        if (self.navigationController?.viewControllers.count ?? 0) > 1 {
            
            self.navigationController?.interactivePopGestureRecognizer!.isEnabled = open
            self.navigationController?.interactivePopGestureRecognizer!.delegate = self
        }else {
            
            self.navigationController?.interactivePopGestureRecognizer!.isEnabled = false
        }
    }
}

