public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Twilio_API_Insights_Types

extension TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomFieldMappingsCapacity: CustomFieldMappingsCapacity.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Twilio.Insights.Failure) -> Twilio.Insights.CustomFieldCapacity
        }
    }
}

extension TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappingsCapacity: HTTP.Interface {}

extension TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappingsCapacity.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/ControlPlane/ConversationInsights/CustomFieldMappingsCapacity"
    }
}
