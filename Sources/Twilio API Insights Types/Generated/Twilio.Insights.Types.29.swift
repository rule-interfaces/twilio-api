public import JSON
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallSummaryAgentSessionSummary: Hashable, Sendable, JSON.Coded {
        public var sessionId: String?
        public var ttsLatencyMs: Twilio.Insights.CallSummaryCrelayRateStats?
        public var sttLatencyMs: Twilio.Insights.CallSummaryCrelayRateStats?
        public var networkLatencyMs: Twilio.Insights.CallSummaryCrelayRateStats?
        public var timeToFirstAudioMs: Twilio.Insights.CallSummaryCrelayRateStats?
        public var applicationLatencyMs: Twilio.Insights.CallSummaryCrelayRateStats?
        public var tokens: Twilio.Insights.CallSummaryCrelayTokenStats?
        public var words: Twilio.Insights.CallSummaryCrelayWordStats?
        public var turns: Int64?
        public var interruptions: Twilio.Insights.CallSummaryCrelayInterruptions?
        public var sessionState: Twilio.Insights.CallSummaryAgentSessionSummary.SessionState?

        public init(
            sessionId: String? = nil,
            ttsLatencyMs: Twilio.Insights.CallSummaryCrelayRateStats? = nil,
            sttLatencyMs: Twilio.Insights.CallSummaryCrelayRateStats? = nil,
            networkLatencyMs: Twilio.Insights.CallSummaryCrelayRateStats? = nil,
            timeToFirstAudioMs: Twilio.Insights.CallSummaryCrelayRateStats? = nil,
            applicationLatencyMs: Twilio.Insights.CallSummaryCrelayRateStats? = nil,
            tokens: Twilio.Insights.CallSummaryCrelayTokenStats? = nil,
            words: Twilio.Insights.CallSummaryCrelayWordStats? = nil,
            turns: Int64? = nil,
            interruptions: Twilio.Insights.CallSummaryCrelayInterruptions? = nil,
            sessionState: Twilio.Insights.CallSummaryAgentSessionSummary.SessionState? = nil
        ) {
            self.sessionId = sessionId
            self.ttsLatencyMs = ttsLatencyMs
            self.sttLatencyMs = sttLatencyMs
            self.networkLatencyMs = networkLatencyMs
            self.timeToFirstAudioMs = timeToFirstAudioMs
            self.applicationLatencyMs = applicationLatencyMs
            self.tokens = tokens
            self.words = words
            self.turns = turns
            self.interruptions = interruptions
            self.sessionState = sessionState
        }
    }
}

extension Twilio.Insights.CallSummaryAgentSessionSummary.SessionState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unknown": .unknown
            case "failure": .failure
            case "ended": .ended
            case "hung_up": .hungUp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "unknown"
        case .failure: "failure"
        case .ended: "ended"
        case .hungUp: "hung_up"
        case .other(let value): value
        }
    }
}

extension Twilio.Insights.CallSummaryAgentSessionSummary {
    public enum SessionState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case failure
        case ended
        case hungUp
        case other(String)
    }
}
