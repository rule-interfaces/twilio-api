public import JSON
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfigurationEvent: Hashable, Sendable, JSON.Coded {
        public var configurations: [String: String]?
        public var languages: [String: Twilio.Insights.ConfigurationEvent.Languages]?

        public init(configurations: [String: String]? = nil, languages: [String: Twilio.Insights.ConfigurationEvent.Languages]? = nil) {
            self.configurations = configurations
            self.languages = languages
        }
    }
}

extension Twilio.Insights.ConfigurationEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Languages: Hashable, Sendable, JSON.Coded {
        public var ttsProvider: String?
        public var voice: String?
        public var transcriptionProvider: String?
        public var speechModel: String?

        public init(ttsProvider: String? = nil, voice: String? = nil, transcriptionProvider: String? = nil, speechModel: String? = nil) {
            self.ttsProvider = ttsProvider
            self.voice = voice
            self.transcriptionProvider = transcriptionProvider
            self.speechModel = speechModel
        }
    }
}
