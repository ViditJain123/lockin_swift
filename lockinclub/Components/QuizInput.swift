import SwiftUI

struct QuizInput: View {
    let placeholder: String
    @Binding var text: String
    var focusState: FocusState<Bool>.Binding

    var body: some View {
        TextField("", text: $text, prompt: Text(placeholder).foregroundColor(.white.opacity(0.4)))
            .font(AppFont.medium(18))
            .foregroundColor(.white)
            .tint(.white)
            .padding(.horizontal, 20)
            .padding(.vertical, 16)
            .background(
                RoundedRectangle(cornerRadius: 14)
                    .fill(Color.white.opacity(0.1))
                    .overlay(
                        RoundedRectangle(cornerRadius: 14)
                            .stroke(Color.white.opacity(0.15), lineWidth: 1)
                    )
            )
            .focused(focusState)
            .autocorrectionDisabled()
            .textInputAutocapitalization(.words)
    }
}

#Preview {
    @Previewable @FocusState var focused: Bool
    @Previewable @State var text = ""

    ZStack {
        Color.black.ignoresSafeArea()
        QuizInput(placeholder: "Enter your name", text: $text, focusState: $focused)
            .padding()
    }
}
