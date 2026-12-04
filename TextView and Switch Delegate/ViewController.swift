//
//  ViewController.swift
//  TextView and Switch Delegate
//
//  Created by Maliki Sreeja Reddy on 12/4/26.
//


import UIKit

class ViewController: UIViewController, UITextViewDelegate {

    @IBOutlet weak var feedbackTextView: UITextView!
    @IBOutlet weak var counterLabel: UILabel!
    @IBOutlet weak var editingSwitch: UISwitch!
    @IBOutlet weak var statusLabel: UILabel!

    override func viewDidLoad() {
        super.viewDidLoad()

        feedbackTextView.delegate = self

        feedbackTextView.text = ""
        counterLabel.text = "0/100"
        statusLabel.text = ""

        editingSwitch.isOn = true

        feedbackTextView.layer.borderWidth = 1
        feedbackTextView.layer.borderColor = UIColor.systemGray.cgColor
        feedbackTextView.layer.cornerRadius = 8
    }

    // Permission to start editing
    func textViewShouldBeginEditing(
        _ textView: UITextView
    ) -> Bool {

        if editingSwitch.isOn {
            return true
        } else {
            statusLabel.text = "Editing is disabled"
            statusLabel.textColor = .systemRed

            return false
        }
    }

    // Called when editing begins
    func textViewDidBeginEditing(_ textView: UITextView) {

        textView.layer.borderWidth = 2
        textView.layer.borderColor = UIColor.systemBlue.cgColor

        statusLabel.text = "Editing started"
        statusLabel.textColor = .systemBlue
    }

    // Called when editing ends
    func textViewDidEndEditing(_ textView: UITextView) {

        textView.layer.borderWidth = 1
        textView.layer.borderColor = UIColor.systemGray.cgColor

        statusLabel.text = "Editing ended"
        statusLabel.textColor = .systemGray
    }

    // Called whenever text changes
    func textViewDidChange(_ textView: UITextView) {

        let count = textView.text.count

        counterLabel.text = "\(count)/100"

        if count == 100 {
            counterLabel.textColor = .systemRed
        } else {
            counterLabel.textColor = .systemGray
        }
    }

    // Restrict input to 100 characters
    func textView(_ textView: UITextView,
                  shouldChangeTextIn range: NSRange,
                  replacementText text: String) -> Bool {

        guard editingSwitch.isOn else {
            return false
        }

        let current = textView.text ?? ""

        guard let r = Range(range, in: current) else {
            return false
        }

        let updated = current.replacingCharacters(
            in: r, with: text
        )

        return updated.count <= 100
    }

    // Switch Value Changed
    @IBAction func switchChanged(_ sender: UISwitch) {

        if sender.isOn {

            statusLabel.text = "Editing enabled"
            statusLabel.textColor = .systemGreen

        } else {

            feedbackTextView.resignFirstResponder()

            statusLabel.text = "Editing disabled"
            statusLabel.textColor = .systemRed
        }
    }

    // Submit Button
    @IBAction func submitTapped(_ sender: UIButton) {

        feedbackTextView.resignFirstResponder()

        let feedback = feedbackTextView.text
            .trimmingCharacters(in: .whitespacesAndNewlines)

        if feedback.isEmpty {

            statusLabel.text = "Please enter feedback"
            statusLabel.textColor = .systemRed

        } else {

            statusLabel.text = "Feedback submitted successfully"
            statusLabel.textColor = .systemGreen
        }
    }
}
