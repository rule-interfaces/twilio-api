import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Conversations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2ParticipantAddress: Hashable, Sendable, JSON.Coded {
        public var address: String
        public var channel: Twilio.Conversations.V2ParticipantAddress.Channel
        @Named("participantId")
        public var participantId: String?

        public init(address: String, channel: Twilio.Conversations.V2ParticipantAddress.Channel, participantId: String? = nil) {
            self.address = address
            self.channel = channel
            self.participantId = participantId
        }
    }
}

extension Twilio.Conversations.V2ParticipantAddress.Channel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VOICE": .voice
            case "SMS": .sms
            case "RCS": .rcs
            case "EMAIL": .email
            case "WHATSAPP": .whatsapp
            case "CHAT": .chat
            case "VIDEO": .video
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .voice: "VOICE"
        case .sms: "SMS"
        case .rcs: "RCS"
        case .email: "EMAIL"
        case .whatsapp: "WHATSAPP"
        case .chat: "CHAT"
        case .video: "VIDEO"
        case .other(let value): value
        }
    }
}

extension Twilio.Conversations.V2ParticipantAddress {
    public enum Channel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case voice
        case sms
        case rcs
        case email
        case whatsapp
        case chat
        case video
        case other(String)
    }
}
