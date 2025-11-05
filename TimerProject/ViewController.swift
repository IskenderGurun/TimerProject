//
//  ViewController.swift
//  TimerProject
//
//  Created by PC on 5.11.2025.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var timeLabel: UILabel!
    var timer = Timer()
    var counter = 0
    override func viewDidLoad() {
        super.viewDidLoad()
        
        counter = 10
        timeLabel.text = "Time : \(counter)"
        
        timer = Timer.scheduledTimer(timeInterval: 1, target: self, selector: #selector(timerFunction), userInfo: nil, repeats: true)
    }
    @objc func timerFunction(){
        counter -= 1
        timeLabel.text = "Time : \(counter)"
        if counter == 0{
            timer.invalidate()
            timeLabel.text = "Time Is Over"
        }
    }
    
    
    @IBAction func buttonClicked(_ sender: Any) {
        print("Button Clicked")
        
    }
}
