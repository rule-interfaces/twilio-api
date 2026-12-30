public import JSON
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1CallEvent: Hashable, Sendable, JSON.Coded {
        public var timestamp: String?
        public var callSid: String?
        public var accountSid: String?
        public var edge: Twilio.Insights.V1CallEvent.Edge?
        public var group: String?
        public var level: Twilio.Insights.V1CallEvent.Level?
        public var name: String?
        public var carrierEdge: JSON?
        public var sipEdge: JSON?
        public var sdkEdge: JSON?
        public var clientEdge: JSON?
        public var conversationRelayData: Twilio.Insights.V1CallEvent.ConversationRelayData?

        public init(
            timestamp: String? = nil,
            callSid: String? = nil,
            accountSid: String? = nil,
            edge: Twilio.Insights.V1CallEvent.Edge? = nil,
            group: String? = nil,
            level: Twilio.Insights.V1CallEvent.Level? = nil,
            name: String? = nil,
            carrierEdge: JSON? = nil,
            sipEdge: JSON? = nil,
            sdkEdge: JSON? = nil,
            clientEdge: JSON? = nil,
            conversationRelayData: Twilio.Insights.V1CallEvent.ConversationRelayData? = nil
        ) {
            self.timestamp = timestamp
            self.callSid = callSid
            self.accountSid = accountSid
            self.edge = edge
            self.group = group
            self.level = level
            self.name = name
            self.carrierEdge = carrierEdge
            self.sipEdge = sipEdge
            self.sdkEdge = sdkEdge
            self.clientEdge = clientEdge
            self.conversationRelayData = conversationRelayData
        }
    }
}

extension Twilio.Insights.V1CallEvent.Edge {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unknown_edge": .unknownEdge
            case "carrier_edge": .carrierEdge
            case "sip_edge": .sipEdge
            case "sdk_edge": .sdkEdge
            case "client_edge": .clientEdge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknownEdge: "unknown_edge"
        case .carrierEdge: "carrier_edge"
        case .sipEdge: "sip_edge"
        case .sdkEdge: "sdk_edge"
        case .clientEdge: "client_edge"
        case .other(let value): value
        }
    }
}

extension Twilio.Insights.V1CallEvent.Level {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNKNOWN": .unknown
            case "DEBUG": .debug
            case "INFO": .info
            case "WARNING": .warning
            case "ERROR": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "UNKNOWN"
        case .debug: "DEBUG"
        case .info: "INFO"
        case .warning: "WARNING"
        case .error: "ERROR"
        case .other(let value): value
        }
    }
}

extension Twilio.Insights.V1CallEvent.ConversationRelayData {
    public static var coder: Twilio.Insights.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Twilio.Insights.has(json, ["session_id", "sequence_number", "tts_latency"]) {
                    return .ttsLatencyRelayData(try Twilio.Insights.TtsLatencyRelayData.coder.parse(json: json))
                }
                if json.isObject && Twilio.Insights.has(json, ["session_id", "sequence_number", "stt_latency"]) {
                    return .sttLatencyRelayData(try Twilio.Insights.SttLatencyRelayData.coder.parse(json: json))
                }
                if json.isObject && Twilio.Insights.has(json, ["session_id", "sequence_number", "interrupt"]) {
                    return .interruptRelayData(try Twilio.Insights.InterruptRelayData.coder.parse(json: json))
                }
                if json.isObject && Twilio.Insights.has(json, ["session_id", "sequence_number", "last_token_received"]) {
                    return .lastTokenReceivedRelayData(try Twilio.Insights.LastTokenReceivedRelayData.coder.parse(json: json))
                }
                if json.isObject && Twilio.Insights.has(json, ["session_id", "sequence_number", "configurations"]) {
                    return .configurationsRelayData(try Twilio.Insights.ConfigurationsRelayData.coder.parse(json: json))
                }
                if json.isObject && Twilio.Insights.has(json, ["session_id", "sequence_number", "language_changed"]) {
                    return .languageChangedRelayData(try Twilio.Insights.LanguageChangedRelayData.coder.parse(json: json))
                }
                if json.isObject && Twilio.Insights.has(json, ["session_id", "sequence_number", "call_wrap_up"]) {
                    return .callWrapUpRelayData(try Twilio.Insights.CallWrapUpRelayData.coder.parse(json: json))
                }
                if json.isObject && Twilio.Insights.has(json, ["session_id", "sequence_number", "error"]) { return .errorRelayData(try Twilio.Insights.ErrorRelayData.coder.parse(json: json)) }
                if json.isObject && Twilio.Insights.has(json, ["session_id", "sequence_number"]) { return .baseRelayData(try Twilio.Insights.BaseRelayData.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .baseRelayData(let value): try Twilio.Insights.BaseRelayData.coder.json(value)
                case .ttsLatencyRelayData(let value): try Twilio.Insights.TtsLatencyRelayData.coder.json(value)
                case .sttLatencyRelayData(let value): try Twilio.Insights.SttLatencyRelayData.coder.json(value)
                case .interruptRelayData(let value): try Twilio.Insights.InterruptRelayData.coder.json(value)
                case .lastTokenReceivedRelayData(let value): try Twilio.Insights.LastTokenReceivedRelayData.coder.json(value)
                case .configurationsRelayData(let value): try Twilio.Insights.ConfigurationsRelayData.coder.json(value)
                case .languageChangedRelayData(let value): try Twilio.Insights.LanguageChangedRelayData.coder.json(value)
                case .callWrapUpRelayData(let value): try Twilio.Insights.CallWrapUpRelayData.coder.json(value)
                case .errorRelayData(let value): try Twilio.Insights.ErrorRelayData.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Twilio.Insights.V1CallEvent {
    public enum Edge: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknownEdge
        case carrierEdge
        case sipEdge
        case sdkEdge
        case clientEdge
        case other(String)
    }
}

extension Twilio.Insights.V1CallEvent {
    public enum Level: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case debug
        case info
        case warning
        case error
        case other(String)
    }
}

extension Twilio.Insights.V1CallEvent {
    public enum ConversationRelayData: Hashable, Sendable, JSON.Coded {
        indirect case baseRelayData(Twilio.Insights.BaseRelayData)
        indirect case ttsLatencyRelayData(Twilio.Insights.TtsLatencyRelayData)
        indirect case sttLatencyRelayData(Twilio.Insights.SttLatencyRelayData)
        indirect case interruptRelayData(Twilio.Insights.InterruptRelayData)
        indirect case lastTokenReceivedRelayData(Twilio.Insights.LastTokenReceivedRelayData)
        indirect case configurationsRelayData(Twilio.Insights.ConfigurationsRelayData)
        indirect case languageChangedRelayData(Twilio.Insights.LanguageChangedRelayData)
        indirect case callWrapUpRelayData(Twilio.Insights.CallWrapUpRelayData)
        indirect case errorRelayData(Twilio.Insights.ErrorRelayData)
        case other(JSON)
    }
}
