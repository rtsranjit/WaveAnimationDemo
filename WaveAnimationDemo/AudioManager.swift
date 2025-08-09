//
//  AudioManager.swift
//  WaveAnimationDemo
//
//  Created by Kumar Gaurav on 06/08/25.
//

import Foundation
import AVFoundation
import Combine

class AudioManager: ObservableObject {
    private var audioEngine = AVAudioEngine()
    private var timer: Timer?
    private let bufferSize: Int = 50 // Number of wave bars
    
    
    @Published var amplitudes: [CGFloat] = Array(repeating: 0.0, count: 50)
    
    //    init() {
    //        startMonitoring()
    //    }
    
    init(simulate: Bool = false) {
        if simulate {
            startSimulatedWaveform()
        } else {
            startRealMicrophoneMonitoring()
        }
    }
    
    private func startSimulatedWaveform() {
        timer = Timer.scheduledTimer(withTimeInterval: 0.05, repeats: true) { _ in
            let newAmplitude = CGFloat.random(in: 0.2...1.0)
            self.amplitudes.append(newAmplitude)
            if self.amplitudes.count > 50 {
                self.amplitudes.removeFirst()
            }
        }
    }
    
    
    
    private func startRealMicrophoneMonitoring() {
        let inputNode = audioEngine.inputNode
        let format = inputNode.inputFormat(forBus: 0)
        
        inputNode.installTap(onBus: 0, bufferSize: 1024, format: format) { buffer, _ in
            guard let channelData = buffer.floatChannelData?[0] else { return }
            
            let samples = Array(UnsafeBufferPointer(start: channelData, count: Int(buffer.frameLength)))
            
            let rms = sqrt(samples.map { $0 * $0 }.reduce(0, +) / Float(buffer.frameLength))
            let avgPower = max(0.2, CGFloat(rms) * 20) // Scale volume
            DispatchQueue.main.async {
                self.amplitudes.append(avgPower)
                if self.amplitudes.count > self.bufferSize {
                    self.amplitudes.removeFirst()
                }
            }
        }
        
        do {
            try audioEngine.start()
        } catch {
            print("Failed to start audioEngine: \(error.localizedDescription)")
        }
    }
    
    deinit {
        //        audioEngine.stop()
        //        audioEngine.inputNode.removeTap(onBus: 0)
        timer?.invalidate()
        
    }
}
