public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3986
public import Twilio
public import Twilio_API_Types

extension TwilioContracts1.Accounts.Calls {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transcriptions: Transcriptions.Interface, Sendable {
        public protocol Interface {
            func update(
                accountSid: String,
                callSid: String,
                sid: String,
                _ request: TwilioContracts1.Accounts.Calls.Transcriptions.Request.Update
            ) async throws(Twilio.Failure) -> Twilio.CallRealtimeTranscription
            func create(accountSid: String, callSid: String, _ request: TwilioContracts1.Accounts.Calls.Transcriptions.Request.Create) async throws(Twilio.Failure) -> Twilio.CallRealtimeTranscription
        }
    }
}

extension TwilioContracts1.Accounts.Calls.Transcriptions: HTTP.Interface {}

extension TwilioContracts1.Accounts.Calls.Transcriptions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2010-04-01/Accounts"
        \.accountSid
        "Calls"
        \.callSid
        "Transcriptions.json"
        HTTP.Body.form(TwilioContracts1.Accounts.Calls.Transcriptions.Request.Create.self)
    }
}

extension TwilioContracts1.Accounts.Calls.Transcriptions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2010-04-01/Accounts"
        \.accountSid
        "Calls"
        \.callSid
        "Transcriptions"
        HTTP.Segment.Value<String>(ending: ".json")
        HTTP.Body.form(TwilioContracts1.Accounts.Calls.Transcriptions.Request.Update.self)
    }
}

extension TwilioContracts1.Accounts.Calls.Transcriptions {
    public enum Request {}
}

extension TwilioContracts1.Accounts.Calls.Transcriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("Name")
        public var name: String?
        @Named("Track")
        public var track: TwilioContracts1.Accounts.Calls.Transcriptions.Request.Create.Track?
        @Named("StatusCallbackUrl")
        public var statusCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("StatusCallbackMethod")
        public var statusCallbackMethod: TwilioContracts1.Accounts.Calls.Transcriptions.Request.Create.StatusCallbackMethod?
        @Named("InboundTrackLabel")
        public var inboundTrackLabel: String?
        @Named("OutboundTrackLabel")
        public var outboundTrackLabel: String?
        @Named("PartialResults")
        public var partialResults: Bool?
        @Named("LanguageCode")
        public var languageCode: String?
        @Named("TranscriptionEngine")
        public var transcriptionEngine: String?
        @Named("ProfanityFilter")
        public var profanityFilter: Bool?
        @Named("SpeechModel")
        public var speechModel: String?
        @Named("Hints")
        public var hints: String?
        @Named("EnableAutomaticPunctuation")
        public var enableAutomaticPunctuation: Bool?
        @Named("IntelligenceService")
        public var intelligenceService: String?
        @Named("ConversationConfiguration")
        public var conversationConfiguration: String?
        @Named("ConversationId")
        public var conversationId: String?
        @Named("TranscriptionConfigurationId")
        public var transcriptionConfigurationId: String?
        @Named("EnableProviderData")
        public var enableProviderData: Bool?

        public init(
            name: String? = nil,
            track: TwilioContracts1.Accounts.Calls.Transcriptions.Request.Create.Track? = nil,
            statusCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            statusCallbackMethod: TwilioContracts1.Accounts.Calls.Transcriptions.Request.Create.StatusCallbackMethod? = nil,
            inboundTrackLabel: String? = nil,
            outboundTrackLabel: String? = nil,
            partialResults: Bool? = nil,
            languageCode: String? = nil,
            transcriptionEngine: String? = nil,
            profanityFilter: Bool? = nil,
            speechModel: String? = nil,
            hints: String? = nil,
            enableAutomaticPunctuation: Bool? = nil,
            intelligenceService: String? = nil,
            conversationConfiguration: String? = nil,
            conversationId: String? = nil,
            transcriptionConfigurationId: String? = nil,
            enableProviderData: Bool? = nil
        ) {
            self.name = name
            self.track = track
            self.statusCallbackUrl = statusCallbackUrl
            self.statusCallbackMethod = statusCallbackMethod
            self.inboundTrackLabel = inboundTrackLabel
            self.outboundTrackLabel = outboundTrackLabel
            self.partialResults = partialResults
            self.languageCode = languageCode
            self.transcriptionEngine = transcriptionEngine
            self.profanityFilter = profanityFilter
            self.speechModel = speechModel
            self.hints = hints
            self.enableAutomaticPunctuation = enableAutomaticPunctuation
            self.intelligenceService = intelligenceService
            self.conversationConfiguration = conversationConfiguration
            self.conversationId = conversationId
            self.transcriptionConfigurationId = transcriptionConfigurationId
            self.enableProviderData = enableProviderData
        }
    }
}

extension TwilioContracts1.Accounts.Calls.Transcriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("Status")
        public let status: TwilioContracts1.Accounts.Calls.Transcriptions.Request.Update.Status

        public init() {
            self.status = .stopped
        }

        private init(status: TwilioContracts1.Accounts.Calls.Transcriptions.Request.Update.Status) {
            self.status = status
        }
    }
}

extension TwilioContracts1.Accounts.Calls.Transcriptions.Request.Create.Track {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.Calls.Transcriptions.Request.Create.StatusCallbackMethod {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.Calls.Transcriptions.Request.Create {
    public enum Track: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundTrack = "inbound_track"
        case outboundTrack = "outbound_track"
        case bothTracks = "both_tracks"
    }
}

extension TwilioContracts1.Accounts.Calls.Transcriptions.Request.Create {
    public enum StatusCallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts1.Accounts.Calls.Transcriptions.Request.Update.Status {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.Calls.Transcriptions.Request.Update {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case stopped
    }
}
