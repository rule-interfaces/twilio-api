import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Twilio_API_Insights_Types

extension TwilioInsightsContracts.API.V1.Voice {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summary: Summary.Interface, Sendable {
        public protocol Interface {
            func get(callSid: String, _ query: TwilioInsightsContracts.API.V1.Voice.Summary.Request.GetQuery) async throws(Twilio.Insights.Failure) -> Twilio.Insights.V1CallSummary
        }
    }
}

extension TwilioInsightsContracts.API.V1.Voice.Summary: HTTP.Interface {}

extension TwilioInsightsContracts.API.V1.Voice.Summary.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Voice"
        \.callSid
        "Summary"
        HTTP.Query.form(TwilioInsightsContracts.API.V1.Voice.Summary.Request.GetQuery.self)
    }
}

extension TwilioInsightsContracts.API.V1.Voice.Summary {
    public enum Request {}
}

extension TwilioInsightsContracts.API.V1.Voice.Summary.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("ProcessingState")
        public var processingState: TwilioInsightsContracts.API.V1.Voice.Summary.Request.GetQuery.ProcessingState?

        public init(processingState: TwilioInsightsContracts.API.V1.Voice.Summary.Request.GetQuery.ProcessingState? = nil) {
            self.processingState = processingState
        }
    }
}

extension TwilioInsightsContracts.API.V1.Voice.Summary.Request.GetQuery.ProcessingState {
    public var description: String { rawValue }
}

extension TwilioInsightsContracts.API.V1.Voice.Summary.Request.GetQuery {
    public enum ProcessingState: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case complete
        case partial
    }
}
