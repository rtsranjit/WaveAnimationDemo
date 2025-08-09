//
//  SoundWaveView.swift
//  WaveAnimationDemo
//
//  Created by Kumar Gaurav on 06/08/25.
//

import SwiftUI

import SwiftUI

struct SoundWaveView: View {
    @ObservedObject var audioManager = AudioManager()

    var body: some View {
        HStack(alignment: .center, spacing: 4) {
            ForEach(audioManager.amplitudes.indices, id: \.self) { index in
                Capsule()
                    .frame(width: 4, height: max(2, audioManager.amplitudes[index] * 100))
                    .animation(.easeOut(duration: 0.2), value: audioManager.amplitudes[index])
            }
        }
        .padding()
        .frame(height: 150)
        .background(Color.black.opacity(0.7))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}


#Preview {
    SoundWaveView()
}
