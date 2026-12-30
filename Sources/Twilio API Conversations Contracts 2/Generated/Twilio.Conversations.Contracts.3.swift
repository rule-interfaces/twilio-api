public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioConversationsContracts2.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ControlPlane: ControlPlane.Interface, Sendable {
        public protocol Interface {
            var configurations: TwilioConversationsContracts2.V2.ControlPlane.Configurations { get }
            var operations: TwilioConversationsContracts2.V2.ControlPlane.Operations { get }
        }
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane: HTTP.Interface {}
