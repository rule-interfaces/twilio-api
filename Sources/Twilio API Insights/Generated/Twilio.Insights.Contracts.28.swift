public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioInsightsContracts.API.V3.ControlPlane {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ConversationInsights: ConversationInsights.Interface, Sendable {
        public protocol Interface {
            var customFieldMappings: TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings { get }
            var customFieldMappingsCapacity: TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappingsCapacity { get }
        }
    }
}

extension TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights: HTTP.Interface {}
