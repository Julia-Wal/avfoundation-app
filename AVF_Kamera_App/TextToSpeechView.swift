//
//  T2SView.swift
//  demo_iOS-app
//
//  Created by Duc Nguyen on 02.11.26.
//

import SwiftUI
import AVFoundation

struct TextToSpeechView: View {
    @State private var text = ""
    @FocusState private var isEditorFocused: Bool
    
    
    // pre settings
    @State private var selectedLanguage = "en-EN"
    
    @State private var speechRate: Float = 0.3
    @State private var pitch: Float = 1.0
    @State private var volume: Float = 0.7

    private let synthesizer = AVSpeechSynthesizer()

    var body: some View {
        
        VStack{
            
            HStack{
                Text("Text to Speech")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
                Spacer()
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(.clear)
            
            VStack(spacing: 20){
            
            ZStack{
                    TextEditor(text: $text)
                        .focused($isEditorFocused)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .scrollContentBackground(.hidden)
                        .background(Color.gray.opacity(0.2))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
             }
                
            // Sprache auswählen
            HStack() {
                Text("Language")

                Picker("Language", selection: $selectedLanguage) {
                    Text("Deutsch").tag("de-DE")
                    Text("English").tag("en-EN")
                    Text("日本語").tag("ja-JP")
                }
                .pickerStyle(.menu)
                .frame(maxWidth: .infinity, alignment: .leading)
            }
                
            // Sprechgeschwindigkeit
            VStack(alignment: .leading) {
                HStack {
                    Text("Speech Rate")
                    Spacer()
                    Text("\(speechRate, specifier: "%.2f")")
                        .foregroundStyle(.secondary)
                }

                Slider(value: $speechRate, in: 0.1...0.7).accentColor(.purple)
            }
                
            // Tonhöhe
            VStack(alignment: .leading) {
                HStack {
                    Text("Pitch")
                    Spacer()
                    Text("\(pitch, specifier: "%.2f")")
                        .foregroundStyle(.secondary)
                }

                Slider(value: $pitch, in: 0.2...2.0).accentColor(.purple)
            }

            // Lautstärke
            VStack(alignment: .leading) {
                HStack {
                    Text("Volume")
                    Spacer()
                    Text("\(volume, specifier: "%.2f")")
                        .foregroundStyle(.secondary)
                }

                Slider(value: $volume, in: 0.0...1.0).accentColor(.purple)
            }
                    
                    HStack{
                        
                        Button("Read out loud") {
                            let utterance = AVSpeechUtterance(
                                string: text
                            )
                            
                            // Einstellungen der Sprachausgabe
                            utterance.rate = speechRate
                            utterance.pitchMultiplier = pitch
                            utterance.postUtteranceDelay = 0.1
                            utterance.volume = volume
                            
                            utterance.voice =
                            AVSpeechSynthesisVoice(language: selectedLanguage)
                            
                            // Sprachausgabe starten
                            synthesizer.speak(utterance)
                        }
                        //.tint(.purple)
                        
                        Button("Stop") {
                            synthesizer.stopSpeaking(at: .immediate)
                        }
                        //.tint(.purple)
                    }
                    .buttonStyle(.borderedProminent)

                // Tastatur schließen, wenn außerhalb getippt wird
                if isEditorFocused{
                    Color.clear
                        .contentShape(Rectangle()) // berührbare Fläche (außerhalb)
                        .onTapGesture {
                            isEditorFocused = false
                        }
                        .allowsHitTesting(true)
                        .zIndex(1) // ebene 1 im zstack
                }
            }
        }
        .padding()
    }
}

#Preview {
    TextToSpeechView()
}
