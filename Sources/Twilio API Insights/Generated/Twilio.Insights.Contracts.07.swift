public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Twilio_API_Insights_Types

extension TwilioInsightsContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Voice: Voice.Interface, Sendable {
        public protocol Interface {
            var settings: TwilioInsightsContracts.API.V1.Voice.Settings { get }
            var annotation: TwilioInsightsContracts.API.V1.Voice.Annotation { get }
            var summaries: TwilioInsightsContracts.API.V1.Voice.Summaries { get }
            var events: TwilioInsightsContracts.API.V1.Voice.Events { get }
            var metrics: TwilioInsightsContracts.API.V1.Voice.Metrics { get }
            var summary: TwilioInsightsContracts.API.V1.Voice.Summary { get }
            func get(callSid: String) async throws(Twilio.Insights.Failure) -> Twilio.Insights.V1Call
        }
    }
}

extension TwilioInsightsContracts.API.V1.Voice: HTTP.Interface {}

extension TwilioInsightsContracts.API.V1.Voice.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/Voice/Settings", "v1/Voice/Summaries")
        "v1/Voice"
        \.callSid
    }
}
