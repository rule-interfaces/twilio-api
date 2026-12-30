public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1CallAnnotation: Hashable, Sendable, JSON.Coded {
        public var callSid: String?
        public var accountSid: String?
        public var answeredBy: Twilio.Insights.V1CallAnnotation.AnsweredBy?
        public var connectivityIssue: Twilio.Insights.V1CallAnnotation.ConnectivityIssue?
        public var qualityIssues: [String]?
        public var spam: Bool?
        public var callScore: Int64?
        public var comment: String?
        public var incident: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            callSid: String? = nil,
            accountSid: String? = nil,
            answeredBy: Twilio.Insights.V1CallAnnotation.AnsweredBy? = nil,
            connectivityIssue: Twilio.Insights.V1CallAnnotation.ConnectivityIssue? = nil,
            qualityIssues: [String]? = nil,
            spam: Bool? = nil,
            callScore: Int64? = nil,
            comment: String? = nil,
            incident: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.callSid = callSid
            self.accountSid = accountSid
            self.answeredBy = answeredBy
            self.connectivityIssue = connectivityIssue
            self.qualityIssues = qualityIssues
            self.spam = spam
            self.callScore = callScore
            self.comment = comment
            self.incident = incident
            self.url = url
        }
    }
}

extension Twilio.Insights.V1CallAnnotation.AnsweredBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unknown_answered_by": .unknownAnsweredBy
            case "human": .human
            case "machine": .machine
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknownAnsweredBy: "unknown_answered_by"
        case .human: "human"
        case .machine: "machine"
        case .other(let value): value
        }
    }
}

extension Twilio.Insights.V1CallAnnotation.ConnectivityIssue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unknown_connectivity_issue": .unknownConnectivityIssue
            case "no_connectivity_issue": .noConnectivityIssue
            case "invalid_number": .invalidNumber
            case "caller_id": .callerId
            case "dropped_call": .droppedCall
            case "number_reachability": .numberReachability
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknownConnectivityIssue: "unknown_connectivity_issue"
        case .noConnectivityIssue: "no_connectivity_issue"
        case .invalidNumber: "invalid_number"
        case .callerId: "caller_id"
        case .droppedCall: "dropped_call"
        case .numberReachability: "number_reachability"
        case .other(let value): value
        }
    }
}

extension Twilio.Insights.V1CallAnnotation {
    public enum AnsweredBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknownAnsweredBy
        case human
        case machine
        case other(String)
    }
}

extension Twilio.Insights.V1CallAnnotation {
    public enum ConnectivityIssue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknownConnectivityIssue
        case noConnectivityIssue
        case invalidNumber
        case callerId
        case droppedCall
        case numberReachability
        case other(String)
    }
}
