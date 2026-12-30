public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioInsightsContracts.API.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ControlPlane: ControlPlane.Interface, Sendable {
        public protocol Interface {
            var conversationInsights: TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights { get }
        }
    }
}

extension TwilioInsightsContracts.API.V3.ControlPlane: HTTP.Interface {}
