public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Twilio_API_Flex_Types

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AnswerSets: AnswerSets.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1InsightsSettingsAnswersets
        }
    }
}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Settings.AnswerSets: HTTP.Interface {}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Settings.AnswerSets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Insights/QualityManagement/Settings/AnswerSets"
    }
}
