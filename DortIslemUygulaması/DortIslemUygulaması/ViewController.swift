//
//  ViewController.swift
//  DortIslemUygulaması
//
//  Created by ŞEYMA on 23.05.2025.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var secondText: UITextField!
    @IBOutlet weak var firstText: UITextField!
    @IBOutlet weak var resultLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    @IBAction func clickedPlus(_ sender: Any) {
        if let firstNumber=Int(firstText.text!){
            if let secondNumber=Int(secondText.text!){
                let result=firstNumber+secondNumber
                resultLabel.text=String(result)
            }
        }
    }
    @IBAction func clickedMinus(_ sender: Any) {
        if let firstNumber=Int(firstText.text!){
            if let secondNumber=Int(secondText.text!){
                let result=firstNumber-secondNumber
                resultLabel.text=String(result)
            }
        }
    }
    @IBAction func clickedMulti(_ sender: Any) {
        if let firstNumber=Int(firstText.text!){
            if let secondNumber=Int(secondText.text!){
                let result=firstNumber*secondNumber
                resultLabel.text=String(result)
            }
        }
    }
    
 
    @IBAction func clickedDivide(_ sender: Any) {
        if let firstNumber=Int(firstText.text!){
            if let secondNumber=Int(secondText.text!){
                if secondNumber==0{
                    resultLabel.text="can not divide by 0"
                    return
                }else{
                    let result=firstNumber / secondNumber
                    resultLabel.text=String(result)
                }
                
            }
        }
        
    }
    
    

}

