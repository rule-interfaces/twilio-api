public import JSON
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LanguageChangedEvent: Hashable, Sendable, JSON.Coded {
        public var ttsLanguageCode: String?
        public var transcriptionLanguageCode: String?

        public init(ttsLanguageCode: String? = nil, transcriptionLanguageCode: String? = nil) {
            self.ttsLanguageCode = ttsLanguageCode
            self.transcriptionLanguageCode = transcriptionLanguageCode
        }
    }
}
