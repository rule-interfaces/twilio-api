public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1CallSummaries: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var callSid: String?
        public var answeredBy: Twilio.Insights.V1CallSummaries.AnsweredBy?
        public var callType: Twilio.Insights.V1CallSummaries.CallType?
        public var callState: Twilio.Insights.V1CallSummaries.CallState?
        public var processingState: Twilio.Insights.V1CallSummaries.ProcessingState?
        public var createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var duration: Int64?
        public var connectDuration: Int64?
        public var from: JSON?
        public var to: JSON?
        public var carrierEdge: JSON?
        public var clientEdge: JSON?
        public var sdkEdge: JSON?
        public var sipEdge: JSON?
        public var tags: [String]?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var attributes: JSON?
        public var properties: JSON?
        public var trust: JSON?
        public var annotation: JSON?
        public var agentSessionSummaries: [Twilio.Insights.CallSummaryAgentSessionSummary]?

        public init(
            accountSid: String? = nil,
            callSid: String? = nil,
            answeredBy: Twilio.Insights.V1CallSummaries.AnsweredBy? = nil,
            callType: Twilio.Insights.V1CallSummaries.CallType? = nil,
            callState: Twilio.Insights.V1CallSummaries.CallState? = nil,
            processingState: Twilio.Insights.V1CallSummaries.ProcessingState? = nil,
            createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            duration: Int64? = nil,
            connectDuration: Int64? = nil,
            from: JSON? = nil,
            to: JSON? = nil,
            carrierEdge: JSON? = nil,
            clientEdge: JSON? = nil,
            sdkEdge: JSON? = nil,
            sipEdge: JSON? = nil,
            tags: [String]? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            attributes: JSON? = nil,
            properties: JSON? = nil,
            trust: JSON? = nil,
            annotation: JSON? = nil,
            agentSessionSummaries: [Twilio.Insights.CallSummaryAgentSessionSummary]? = nil
        ) {
            self.accountSid = accountSid
            self.callSid = callSid
            self.answeredBy = answeredBy
            self.callType = callType
            self.callState = callState
            self.processingState = processingState
            self.createdTime = createdTime
            self.startTime = startTime
            self.endTime = endTime
            self.duration = duration
            self.connectDuration = connectDuration
            self.from = from
            self.to = to
            self.carrierEdge = carrierEdge
            self.clientEdge = clientEdge
            self.sdkEdge = sdkEdge
            self.sipEdge = sipEdge
            self.tags = tags
            self.url = url
            self.attributes = attributes
            self.properties = properties
            self.trust = trust
            self.annotation = annotation
            self.agentSessionSummaries = agentSessionSummaries
        }
    }
}

extension Twilio.Insights.V1CallSummaries.AnsweredBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unknown": .unknown
            case "machine_start": .machineStart
            case "machine_end_beep": .machineEndBeep
            case "machine_end_silence": .machineEndSilence
            case "machine_end_other": .machineEndOther
            case "human": .human
            case "fax": .fax
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "unknown"
        case .machineStart: "machine_start"
        case .machineEndBeep: "machine_end_beep"
        case .machineEndSilence: "machine_end_silence"
        case .machineEndOther: "machine_end_other"
        case .human: "human"
        case .fax: "fax"
        case .other(let value): value
        }
    }
}

extension Twilio.Insights.V1CallSummaries.CallType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "carrier": .carrier
            case "sip": .sip
            case "trunking": .trunking
            case "client": .client
            case "whatsapp": .whatsapp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .carrier: "carrier"
        case .sip: "sip"
        case .trunking: "trunking"
        case .client: "client"
        case .whatsapp: "whatsapp"
        case .other(let value): value
        }
    }
}

extension Twilio.Insights.V1CallSummaries.CallState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ringing": .ringing
            case "completed": .completed
            case "busy": .busy
            case "fail": .fail
            case "noanswer": .noanswer
            case "canceled": .canceled
            case "answered": .answered
            case "undialed": .undialed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ringing: "ringing"
        case .completed: "completed"
        case .busy: "busy"
        case .fail: "fail"
        case .noanswer: "noanswer"
        case .canceled: "canceled"
        case .answered: "answered"
        case .undialed: "undialed"
        case .other(let value): value
        }
    }
}

extension Twilio.Insights.V1CallSummaries.ProcessingState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "complete": .complete
            case "partial": .partial
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .complete: "complete"
        case .partial: "partial"
        case .other(let value): value
        }
    }
}

extension Twilio.Insights.V1CallSummaries {
    public enum AnsweredBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case machineStart
        case machineEndBeep
        case machineEndSilence
        case machineEndOther
        case human
        case fax
        case other(String)
    }
}

extension Twilio.Insights.V1CallSummaries {
    public enum CallType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case carrier
        case sip
        case trunking
        case client
        case whatsapp
        case other(String)
    }
}

extension Twilio.Insights.V1CallSummaries {
    public enum CallState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ringing
        case completed
        case busy
        case fail
        case noanswer
        case canceled
        case answered
        case undialed
        case other(String)
    }
}

extension Twilio.Insights.V1CallSummaries {
    public enum ProcessingState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case complete
        case partial
        case other(String)
    }
}
