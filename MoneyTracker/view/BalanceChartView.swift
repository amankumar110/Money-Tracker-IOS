//
//  BalanceChartView.swift
//  MoneyTracker
//
//  Created by Aman Talreja on 25/02/2026.
//
import UIKit

class BalanceChartView : UIView {
    
    
    private var backgroundLayer = CAShapeLayer()
    private var progressLayer = CAShapeLayer()
    
    private var progress : Double = 0.75 {
        didSet {
            updateProgress()
        }
    }
    
    func setProgress(_ progress: Double) {
        if !progress.isNaN && progress >= 0 {
            self.progress = progress
        }
    }
    
    
    // This is called when you create the view in code
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupLayers()
    }

    // This is called when the view is loaded from a Storyboard
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupLayers()
    }
    
    func setupLayers() {
        
        backgroundLayer.strokeColor = UIColor.primaryAccent.cgColor
        backgroundLayer.lineWidth = 30
        backgroundLayer.lineCap = .butt
        backgroundLayer.fillColor = UIColor.clear.cgColor
        
        layer.addSublayer(backgroundLayer)
        
        progressLayer.strokeColor = UIColor.colorWarning.cgColor
        progressLayer.lineWidth = 30
        progressLayer.lineCap = .butt
        progressLayer.strokeStart = 0
        progressLayer.fillColor = UIColor.clear.cgColor
        
        layer.addSublayer(progressLayer)
        
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        
        // Set frames before paths
        backgroundLayer.frame = bounds
        progressLayer.frame = bounds
        
        let center = CGPoint(x: bounds.midX, y: bounds.midY)
        let radius = (min(bounds.width, bounds.height) - backgroundLayer.lineWidth) / 2
        
        // This path starts at the top (12 o'clock)
        let path = UIBezierPath(arcCenter: center,
                                radius: radius,
                                startAngle: -.pi / 2,
                                endAngle: .pi * 1.5,
                                clockwise: true)
        
        backgroundLayer.path = path.cgPath
        progressLayer.path = path.cgPath
        
        updateProgress()
    }
    
    
    func updateProgress() {
        progressLayer.strokeEnd = CGFloat(progress)
    }
    
}
