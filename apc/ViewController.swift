//
//  ViewController.swift
//  apc
//
//  Created by ovfun on 16/3/8.
//  Copyright © 2016年 @天意. All rights reserved.
//

import UIKit
import RxSwift
import RxCocoa
import Photos

class ViewController: UIViewController, CanGetImage {

    @IBOutlet weak var ls: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        ls.addHeaderRefresh {
            print("~~~~~~~~~~~~")
            self.ls.endErrorRefresh()
        }
    }

    @IBAction func timer() {

        let _ = showSelectedImage().subscribe()
    }
}
