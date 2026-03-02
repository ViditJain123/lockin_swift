import SwiftUI
import SuperwallKit

struct PaywallView: View {
    var body: some View {
        Color.black
            .ignoresSafeArea()
            .onAppear {
                Superwall.shared.register(placement: "campaign_trigger")
            }
            .navigationBarHidden(true)
    }
}

#Preview {
    PaywallView()
}
