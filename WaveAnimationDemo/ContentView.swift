//
//  ContentView.swift
//  WaveAnimationDemo
//
//  Created by Kumar Gaurav on 06/08/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Text("🎵 Live Audio Wave")
                .font(.title)
                .foregroundColor(.white)
            SoundWaveView()
        }
        .padding()
        .background(Color.gray.opacity(0.2))
        .ignoresSafeArea()
    }
}


#Preview {
    ContentView()
}
