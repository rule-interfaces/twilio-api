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
    public struct Annotation: Annotation.Interface, Sendable {
        public protocol Interface {
            func get(callSid: String) async throws(Twilio.Insights.Failure) -> Twilio.Insights.V1CallAnnotation
            func update(callSid: String, _ request: TwilioInsightsContracts.API.V1.Voice.Annotation.Request.Update) async throws(Twilio.Insights.Failure) -> Twilio.Insights.V1CallAnnotation
        }
    }
}

extension TwilioInsightsContracts.API.V1.Voice.Annotation: HTTP.Interface {}

extension TwilioInsightsContracts.API.V1.Voice.Annotation.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Voice"
        \.callSid
        "Annotation"
    }
}

extension TwilioInsightsContracts.API.V1.Voice.Annotation.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Voice"
        \.callSid
        "Annotation"
        HTTP.Body.form(TwilioInsightsContracts.API.V1.Voice.Annotation.Request.Update.self)
    }
}

extension TwilioInsightsContracts.API.V1.Voice.Annotation {
    public enum Request {}
}

extension TwilioInsightsContracts.API.V1.Voice.Annotation.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("AnsweredBy")
        public var answeredBy: TwilioInsightsContracts.API.V1.Voice.Annotation.Request.Update.AnsweredBy?
        @Named("ConnectivityIssue")
        public var connectivityIssue: TwilioInsightsContracts.API.V1.Voice.Annotation.Request.Update.ConnectivityIssue?
        @Named("QualityIssues")
        public var qualityIssues: String?
        @Named("Spam")
        public var spam: Bool?
        @Named("CallScore")
        public var callScore: Int64?
        @Named("Comment")
        public var comment: String?
        @Named("Incident")
        public var incident: String?

        public init(
            answeredBy: TwilioInsightsContracts.API.V1.Voice.Annotation.Request.Update.AnsweredBy? = nil,
            connectivityIssue: TwilioInsightsContracts.API.V1.Voice.Annotation.Request.Update.ConnectivityIssue? = nil,
            qualityIssues: String? = nil,
            spam: Bool? = nil,
            callScore: Int64? = nil,
            comment: String? = nil,
            incident: String? = nil
        ) {
            self.answeredBy = answeredBy
            self.connectivityIssue = connectivityIssue
            self.qualityIssues = qualityIssues
            self.spam = spam
            self.callScore = callScore
            self.comment = comment
            self.incident = incident
        }
    }
}

extension TwilioInsightsContracts.API.V1.Voice.Annotation.Request.Update.AnsweredBy {
    public var description: String { rawValue }
}

extension TwilioInsightsContracts.API.V1.Voice.Annotation.Request.Update.ConnectivityIssue {
    public var description: String { rawValue }
}

extension TwilioInsightsContracts.API.V1.Voice.Annotation.Request.Update {
    public enum AnsweredBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case unknownAnsweredBy = "unknown_answered_by"
        case human
        case machine
    }
}

extension TwilioInsightsContracts.API.V1.Voice.Annotation.Request.Update {
    public enum ConnectivityIssue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case unknownConnectivityIssue = "unknown_connectivity_issue"
        case noConnectivityIssue = "no_connectivity_issue"
        case invalidNumber = "invalid_number"
        case callerId = "caller_id"
        case droppedCall = "dropped_call"
        case numberReachability = "number_reachability"
    }
}
