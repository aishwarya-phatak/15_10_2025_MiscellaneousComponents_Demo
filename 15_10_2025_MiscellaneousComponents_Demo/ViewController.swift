//
//  ViewController.swift
//  15_10_2025_MiscellaneousComponents_Demo
//
//  Created by Vishal Jagtap on 11/02/26.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var textLabel: UILabel!
    @IBOutlet weak var uiSwitch: UISwitch!
    @IBOutlet weak var uiStepper: UIStepper!
    @IBOutlet weak var uiSlider: UISlider!
    @IBOutlet weak var datePicker1: UIDatePicker!
    let dateFormatter = DateFormatter()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        stepperInitialSettings()
        sliderInitialSettings()
    }
    
    func stepperInitialSettings(){
        uiStepper.minimumValue = 0.0
        uiStepper.maximumValue = 20.0
        uiStepper.value = 0.0
        uiStepper.stepValue = 1.0
    }
    
    func sliderInitialSettings(){
        uiSlider.minimumValue = 0.0
        uiSlider.maximumValue = 100.0
        uiSlider.value = 0.0
        uiSlider.sliderStyle = .default
        uiSlider.maximumTrackTintColor = .red
        uiSlider.minimumTrackTintColor = .blue
        uiSlider.setThumbImage(UIImage(systemName: "pencil.circle"), for: .normal)
    }
    
    func datePickerInitialSettings(){
        datePicker1.datePickerMode = .date
        datePicker1.preferredDatePickerStyle = .inline
    }
    
    @IBAction func stepperClicked(_ sender: UIStepper) {
        self.textLabel.text = String(sender.value)
    }
    
    @IBAction func switchOnOffClicked(_ sender: UISwitch) {
        if sender.isOn {
            let uiAlertController = UIAlertController(title: "Change to On", message: "You are changing to On", preferredStyle: .alert)
            let okAction = UIAlertAction(title: "Ok", style: .default) { action in
                print("Ok")
            }
            
            let cancelAction = UIAlertAction(title: "Cancel", style: .default) { action in
                print("Cancel")
            }
            
            uiAlertController.addAction(okAction)
            uiAlertController.addAction(cancelAction)
            
            self.present(uiAlertController, animated: true)
            self.textLabel.text = "On"
        }else{
            
            self.textLabel.text = "Off"
        }
    }
    
    @IBAction func sliderAction(_ sender: UISlider) {
        self.textLabel.text = String(sender.value)
    }
 
    @IBAction func datePickerClicked(_ sender: UIDatePicker) {
        dateFormatter.dateFormat = "dd/MM/yyyy"
        self.textLabel.text = dateFormatter.string(from: datePicker1.date)
    }
}
