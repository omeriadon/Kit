//
//  MetronomeView.swift
//  Kit Watch App
//
//  Created by Adon Omeri on 27/12/2025.
//

import Defaults
import SwiftUI
import WatchKit

struct MetronomeView: View {
    @Default(.metronomeSpeed) var metronomeSpeed
    @Default(.metronomeHaptics) var metronomeHaptics

    @State var isPlaying = false
    @State private var isWhite = true
    @State private var timer: DispatchSourceTimer?

    var interval: TimeInterval {
        60.0 / Double(max(metronomeSpeed, 1))
    }

    var body: some View {
        Picker("BPM", selection: $metronomeSpeed) {
            ForEach(20 ... 300, id: \.self) { bpm in
                Text("\(bpm)").tag(bpm)
            }
        }
        .padding(.bottom)
        .pickerStyle(.wheel)
        .focusable(true)
        .toolbar {
            ToolbarItemGroup(placement: .bottomBar) {
                Button {
                    metronomeHaptics.toggle()
                } label: {
                    Label("Haptics", systemImage: metronomeHaptics ? "applewatch.radiowaves.left.and.right" : "applewatch.slash")
                        .contentTransition(.symbolEffect(.replace.magic(fallback: .upUp.byLayer), options: .nonRepeating))
                        .labelStyle(.iconOnly)
                        .foregroundStyle(metronomeHaptics ? .green : .red)
                }
                .controlSize(.extraLarge)
                .onChange(of: metronomeHaptics) {
                    print(metronomeHaptics)
                    if metronomeHaptics {
                        WKInterfaceDevice.current().play(.start)
                    }
                }

                Spacer()

                Button {
                    isPlaying = true
                } label: {
                    Label("Start", systemImage: "play")
                        .labelStyle(.iconOnly)
                }
                .controlSize(.extraLarge)
                .tint(.green)
            }
        }
        .sheet(isPresented: $isPlaying) {
            TabView {
                Tab {
                    metronomeFlashing
                } label: {
                    Label("Flashing", systemImage: "circle.lefthalf.filled")
                }
                Tab {
                    metronomeNice
                } label: {
                    Label("Flashing", systemImage: "stroke.line.diagonal")
                }
            }
            .navigationTitle(metronomeSpeed.description + " BPM")
            .tabViewStyle(.verticalPage)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button {
                        stop()
                        isPlaying = false
                    } label: {
                        Label("Close", systemImage: "xmark")
                    }
                }
            }
            .interactiveDismissDisabled(true)
            .onAppear { start() }
            .onDisappear { stop() }
        }
    }

    var metronomeFlashing: some View {
        Rectangle()
            .fill(isWhite ? .white : .black)
            .ignoresSafeArea(edges: [.leading, .bottom, .trailing, .top])
            .padding(.top, 20)
    }

    var metronomeNice: some View {
        GeometryReader { geo in
            VStack {
                Rectangle()
                    .fill(.green)
                    .frame(width: 13, height: geo.size.height * 0.9)
                    .clipShape(.capsule)
                    .rotationEffect(.degrees(isWhite ? 15 : -15), anchor: .bottom)
                    .animation(.interpolatingSpring(stiffness: 400, damping: 25), value: isWhite)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(.black)
        }
        .ignoresSafeArea(edges: [.leading, .bottom, .trailing])
    }

    private func start() {
        stop()

        let t = DispatchSource.makeTimerSource(queue: .main)
        t.schedule(deadline: .now(), repeating: interval)
        t.setEventHandler {
            self.isWhite.toggle()

            if self.metronomeHaptics {
                WKInterfaceDevice.current().play(.start)
            }
        }
        t.resume()
        timer = t
    }

    private func stop() {
        timer?.cancel()
        timer = nil
    }
}

#Preview {
    MetronomeView()
}
