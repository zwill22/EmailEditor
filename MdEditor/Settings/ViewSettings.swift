//
//  ViewSettings.swift
//  MdEditor
//
//  Created by Zack Williams on 07-12-2026.
//

import SwiftUI

struct ViewSettings: View {
    @AppStorage("zoom") var zoom: Int = 120
    @AppStorage("zoomIncrement") var zoomIncrement: Int = 10
    @AppStorage("maxZoom") var maxZoom: Int = 200
    @AppStorage("defaultZoom") var defaultZoom: Int = 120

    @State private var zoomSlider = 120.0
    @State private var incrementSlider = 10.0
    @State private var maxZoomSlider = 400.0

    let formatter: NumberFormatter = {
        let formatter = NumberFormatter()
        formatter.numberStyle = .none
        formatter.minimumIntegerDigits = 1
        formatter.maximumIntegerDigits = 3
        return formatter
    }()
    
    var maxZoomSliderMax: Double {
        var maxZ = incrementSlider
        while maxZ < 400 {
            maxZ = maxZ + incrementSlider
        }
        
        return maxZ
    }

    private var zoomControl: some View {
        Slider(
            value: $zoomSlider,
            in: incrementSlider...maxZoomSlider,
            step: Double.Stride(max(zoomIncrement, 1))
        ) {
            Text("Zoom: \(zoom) %").padding()
        }
        .onChange(of: zoomSlider) { _, newValue in
            zoom = Int(newValue)
        }
    }

    private var incrementControl: some View {
        Slider(
            value: $incrementSlider,
            in: Double(1)...Double(20),
            step: Double.Stride(1)
        ) {
            Text("Increments: \(zoomIncrement) %").padding()
        }
        .onChange(of: incrementSlider) { _, newValue in
            zoomIncrement = Int(newValue)
            
            if zoom < zoomIncrement {
                zoomSlider = newValue
                zoom = zoomIncrement
            }
        }
    }

    private var rangeControl: some View {
        Slider(
            value: $maxZoomSlider,
            in: incrementSlider...maxZoomSliderMax,
            step: Double.Stride(max(incrementSlider, 1))
        ) {
            Text("Max Zoom: \(maxZoom) %").padding()
        }
        .onChange(of: maxZoomSlider) { _, newValue in
            maxZoom = Int(newValue)
            
            if zoom > maxZoom {
                zoomSlider = newValue
                zoom = maxZoom
            }
        }
    }

    var body: some View {
        Form {
            zoomControl

            incrementControl

            rangeControl
        }
        .onAppear {
            zoomSlider = Double(zoom)
            incrementSlider = Double(zoomIncrement)
            maxZoomSlider = Double(maxZoom)
        }
        .padding()

    }
}

#Preview {
    ViewSettings()
}
