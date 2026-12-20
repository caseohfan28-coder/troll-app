import SwiftUI

struct MainView: View {
    @StateObject private var peerManager = PeerManager.shared
    @State private var statusMessage = "Scanning for devices..."
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Troll Connect")
                .font(.largeTitle)
                .bold()
            
            Text(statusMessage)
                .foregroundColor(.gray)
            
            List(peerManager.connectedPeers, id: \.displayName) { peer in
                HStack {
                    Image(systemName: "person.fill")
                    Text(peer.displayName)
                }
            }
            
            Button(action: runSelfTest) {
                Label("Test Myself", systemImage: "iphone.gen3.radiowaves.left.and.right")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
        }
        .padding()
    }
    
    private func runSelfTest() {
        // 1. Send a notification that looks like iMessage
        sendFakeAppNotification(appName: "Messages", body: "Connection established! If you see this, the pipe works.")
        
        // 2. Update UI
        statusMessage = "Test Sent! Check your notification center."
    }
}