public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioConversationsContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var controlPlane: TwilioConversationsContracts2.V2.ControlPlane { get }
            var conversations: TwilioConversationsContracts2.V2.Conversations { get }
        }
    }
}

extension TwilioConversationsContracts2.V2: HTTP.Interface {}
