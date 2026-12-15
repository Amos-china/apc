//
//  ZHRefreshHeader.swift
//  apc
//
//  Created by mc on 2018/1/30.
//  Copyright © 2018年 @天意. All rights reserved.
//

import UIKit
import RxSwift
import RxCocoa

open class ZHRefreshHeader: UIRefreshControl {
    
    var didStartRefresh: (() -> ())?
    fileprivate var myScrollView: UIScrollView!
    lazy var refreshView: BallAnimationView = {
        let v = BallAnimationView(frame: self.bounds)
        v.tintColor = self.myScrollView.tintColor
        self.insertSubview(v, at: 0)
        return v
    }()
    var disBag = DisposeBag()
    var isAnimation = false

    deinit {
        print("ZHRefreshHeader.deinit")
        self.myScrollView.removeObserver(self, forKeyPath: "contentOffset")
    }

    open override func willMove(toSuperview newSuperview: UIView?) {
        super.willMove(toSuperview: newSuperview)
        
        guard let v = newSuperview as? UIScrollView else {return}
        self.backgroundColor = UIColor.clear
        
        self.myScrollView = v
        self.myScrollView.addObserver(self, forKeyPath: "contentOffset", options: .new, context: nil)
    }
    
    override open func beginRefreshing() {
        guard !isAnimation && refState == .dragging else {return}
        super.beginRefreshing()
        
        print("开始刷新")
        isAnimation = true
        self.refreshView.start()
        self.didStartRefresh?()
        refState = .start
    }
    
    override open func endRefreshing() {
        super.endRefreshing()

        refreshView.stop()
        isAnimation = false
        print("结束刷新")
        refState = .end
    }

    enum RefreshState {
        case dragging
        case start
        case end
    }
    var refState = RefreshState.end
    override open func observeValue(forKeyPath keyPath: String?, of object: Any?, change: [NSKeyValueChangeKey : Any]?, context: UnsafeMutableRawPointer?) {
        guard keyPath == "contentOffset" else {return}
        
        if myScrollView.isDragging && refState == .end {
            refState = .dragging
        }else {
            refState = .end
        }
        
        guard myScrollView.contentOffset.y <= 0 else {return}
        let p = CGFloat(min(50, abs(myScrollView.contentOffset.y * 2))) / CGFloat(50)
        self.refreshView.setProgress(p)
       
        var x = CGFloat(-60)
        if #available(iOS 11.0, *) {
            x -= myScrollView.adjustedContentInset.top
        }
//        if #available(iOS 11.0, *) {
//            print(refState,
//                  x,
//                  myScrollView.contentOffset.y,
//                  myScrollView.adjustedContentInset.top,
//                  myScrollView.isDragging)
//        }
        guard myScrollView.contentOffset.y < x,
                refState == .dragging  else {return}
        self.beginRefreshing()
    }
}
