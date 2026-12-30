public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Conversations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2ContentTranscription: Hashable, Sendable, JSON.Coded {
        public let type: Twilio.Conversations.V2ContentTranscription.TypeValue
        public var text: String
        public var transcription: Twilio.Conversations.V2ContentTranscription.Transcription?

        public init(text: String, transcription: Twilio.Conversations.V2ContentTranscription.Transcription? = nil) {
            self.text = text
            self.transcription = transcription
            self.type = .transcription
        }

        private init(type: Twilio.Conversations.V2ContentTranscription.TypeValue, text: String, transcription: Twilio.Conversations.V2ContentTranscription.Transcription?) {
            self.type = type
            self.text = text
            self.transcription = transcription
        }
    }
}

extension Twilio.Conversations.V2ContentTranscription.TypeValue {
    public var description: String { rawValue }
}

extension Twilio.Conversations.V2ContentTranscription.Transcription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Words: Hashable, Sendable, JSON.Coded {
        public var text: String
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("endTime")
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(text: String, startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.text = text
            self.startTime = startTime
            self.endTime = endTime
        }
    }
}

extension Twilio.Conversations.V2ContentTranscription {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case transcription = "TRANSCRIPTION"
    }
}

extension Twilio.Conversations.V2ContentTranscription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transcription: Hashable, Sendable, JSON.Coded {
        public var channel: Int64?
        public var confidence: Double?
        public var engine: String?
        public var words: [Twilio.Conversations.V2ContentTranscription.Transcription.Words]?

        public init(channel: Int64? = nil, confidence: Double? = nil, engine: String? = nil, words: [Twilio.Conversations.V2ContentTranscription.Transcription.Words]? = nil) {
            self.channel = channel
            self.confidence = confidence
            self.engine = engine
            self.words = words
        }
    }
}
