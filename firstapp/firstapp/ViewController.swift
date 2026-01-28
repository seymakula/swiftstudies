//
//  ViewController.swift
//  firstapp
//
//  Created by ŞEYMA on 26.01.2025.
//

import UIKit

class ViewController: UIViewController {
    @IBOutlet weak var label1: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }


    @IBAction func buttonclicked(_ sender: Any) {
        label1.text="değiştirildi"
    }
}

