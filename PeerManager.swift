import Foundation
import MultipeerConnectivity

class PeerManager: NSObject, ObservableObject {
    static let shared = PeerManager()
    
    @Published var connectedPeers: [MCPeerID] = []
    private var session: MCSession?
    private var advertiser: MCNearbyServiceAdvertiser?
    private var browser: MCNearbyServiceBrowser?
    
    override init() {
        super.init()
        setupSession()
    }
    
    private func setupSession() {
        // Create a unique service type so your app doesn't clash with others
        let serviceType = "troll-app-v1"
        
        session = MCSession(peer: MCPeerID(displayName: UIDevice.current.name), securityIdentity: nil, encryptionRequired: true)
        session?.delegate = self
        
        advertiser = MCNearbyServiceAdvertiser(peer: session!.peer, discoveryInfo: [:], serviceType: serviceType)
        advertiser?.delegate = self
        advertiser?.startAdvertisingPeer()
        
        browser = MCNearbyServiceBrowser(peer: session!.peer, serviceType: serviceType)
        browser?.delegate = self
        browser?.startBrowsingForPeers()
    }
}

// MARK: - Delegate Methods
extension PeerManager: MCSessionDelegate {
    func session(_ session: MCSession, peerDidChangeState peerID: MCPeerID) {
        if peerID.displayName != UIDevice.current.name {
            switch peerID.state {
            case .connected:
                print("✅ Connected to \(peerID.displayName)")
                connectedPeers.append(peerID)
            case .disconnected:
                print("❌ Lost connection with \(peerID.displayName)")
                connectedPeers.removeAll { $0 == peerID }
            default: break
            }
        }
    }
}

extension PeerManager: MCNearbyServiceAdvertiserDelegate {
    func advertiser(_ advertiser: MCNearbyServiceAdvertiser, didReceiveInvitationFromPeer peerID: MCPeerID, withContext context: Data?, invitationHandler: @escaping (Bool, MCSession?) -> Void) {
        // Automatically accept connections!
        invitationHandler(true, session)
    }
}

extension PeerManager: MCNearbyServiceBrowserDelegate {
    func browser(_ browser: MCNearbyServiceBrowser, foundPeer peerID: MCPeerID, withDiscoveryInfo info: [String : String]?) {
        // Automatically invite them!
        browser.invitePeer(peerID, toSession: session!, withContext: nil, timeout: 10)
    }
}