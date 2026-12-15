//
//  TableViewController.swift
//  apc
//
//  Created by ovfun on 2017/5/17.
//  Copyright © 2017年 @天意. All rights reserved.
//

import UIKit

class TableViewController: UITableViewController {
    

    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        tableView.addHeaderRefresh {
            print("~~~~~~~~~~~~")
            self.tableView.endErrorRefresh()
        }
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
}

