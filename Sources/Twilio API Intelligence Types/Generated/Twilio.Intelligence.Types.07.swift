public import JSON
public import JSON_Macros

extension Twilio.Intelligence {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TranscriptSentence: Hashable, Sendable, JSON.Coded {
        public var mediaChannel: Int64?
        public var sentenceIndex: Int64?
        public var startTime: String?
        public var endTime: String?
        public var transcript: String?
        public var sid: String?
        public var confidence: String?
        public var words: [JSON]?

        public init(
            mediaChannel: Int64? = nil,
            sentenceIndex: Int64? = nil,
            startTime: String? = nil,
            endTime: String? = nil,
            transcript: String? = nil,
            sid: String? = nil,
            confidence: String? = nil,
            words: [JSON]? = nil
        ) {
            self.mediaChannel = mediaChannel
            self.sentenceIndex = sentenceIndex
            self.startTime = startTime
            self.endTime = endTime
            self.transcript = transcript
            self.sid = sid
            self.confidence = confidence
            self.words = words
        }
    }
}
