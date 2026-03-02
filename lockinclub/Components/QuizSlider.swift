import SwiftUI
import UIKit

struct QuizSlider: UIViewRepresentable {
    @Binding var value: Int
    let range: ClosedRange<Int>
    var accentColor: Color = .orange
    var trackColor: Color = Color(red: 0.11, green: 0.11, blue: 0.12) // #1C1C1E

    func makeCoordinator() -> Coordinator {
        Coordinator(value: $value, range: range)
    }

    func makeUIView(context: Context) -> UISlider {
        let slider = UISlider()
        slider.minimumValue = Float(range.lowerBound)
        slider.maximumValue = Float(range.upperBound)
        slider.value = Float(value)
        slider.isContinuous = true

        slider.minimumTrackTintColor = UIColor(accentColor)
        slider.maximumTrackTintColor = UIColor(trackColor)
        slider.thumbTintColor = .white

        slider.addTarget(
            context.coordinator,
            action: #selector(Coordinator.valueChanged(_:)),
            for: .valueChanged
        )

        return slider
    }

    func updateUIView(_ slider: UISlider, context: Context) {
        let snapped = Float(value)
        if slider.value != snapped {
            slider.value = snapped
        }
        slider.minimumTrackTintColor = UIColor(accentColor)
        slider.maximumTrackTintColor = UIColor(trackColor)
    }

    class Coordinator: NSObject {
        var value: Binding<Int>
        let range: ClosedRange<Int>
        private let haptic = UIImpactFeedbackGenerator(style: .light)
        private var lastSnappedValue: Int

        init(value: Binding<Int>, range: ClosedRange<Int>) {
            self.value = value
            self.range = range
            self.lastSnappedValue = value.wrappedValue
            super.init()
            haptic.prepare()
        }

        @objc func valueChanged(_ slider: UISlider) {
            let snapped = Int(slider.value.rounded())
            let clamped = min(max(snapped, range.lowerBound), range.upperBound)

            if clamped != lastSnappedValue {
                lastSnappedValue = clamped
                haptic.impactOccurred()
                haptic.prepare()
            }

            value.wrappedValue = clamped
            slider.value = Float(clamped)
        }
    }
}
