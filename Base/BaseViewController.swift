//
//  BaseViewController.swift
//  Reselling
//
//  Created by ZhangYuting on 15/5/8.
//  Copyright (c) 2015年 wjt. All rights reserved.
//

import UIKit

open class BaseViewController: UIViewController,BaseViewControllerProtocol {
    
    public var didBackBlock: (() -> ())?
    @IBInspectable public var autoBackStyle: Bool = true
    lazy var leftItem: UIButton = {
        return self.setupLeftItem()
    }()
    
    var leftItemImage: String?{
        didSet{
            setupLeftItem(title: nil, image: leftItemImage)
        }
    }
    
    func setupLeftItem(title: String?, image: String?) {
        if let title = title {
            leftItem.setTitle(title, for: .normal)
        }
        
        if let image = image {
            leftItem.setImage(UIImage(named: image), for: .normal)
            leftItem.setImage(UIImage(named: image), for: .highlighted)
        }
    }
    
    override open func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        self.view.endEditing(true)
    }
    
    override open func viewDidLoad() {
        super.viewDidLoad()
        
        if autoBackStyle {
            _ = leftItem
        }
        
        self.gestureBack(true)
    }
    
    @IBAction open func backButtontClick(){
        
        didBackBlock?()
        if (self.navigationController?.children.count ?? 0) > 1{
            
            _ = self.navigationController?.popViewController(animated: true)
        }else {
            
            self.dismiss(animated: true, completion: nil)
        }
    }
    
    deinit {
        print(String(describing: type(of: self)), #function)
    }
    
    // 在使用 Container View 时，把子控制器的 didMoveToParentViewController 方法当作 viewDidLoad 事件使用时，有时候会被运行 2 次, 有可能会产生 Bug
    // 此时可以用 viewDidEmbeded 取代 didMoveToParentViewController, viewDidEmbeded 方法只会运行 1 次
    override open func didMove(toParent parent: UIViewController?) {
        super.didMove(toParent: parent)

        if embeded {
            didBackBlock?()
            print("离开:",String(describing: type(of: self)), #function)
        }

        if !embeded {
            embeded = true
            viewDidEmbeded()
        }
    }
    fileprivate var embeded = false
    open func viewDidEmbeded() {}

}
