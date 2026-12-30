public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Conversations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2Participant: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("conversationId")
        public var conversationId: String
        @Named("accountId")
        public var accountId: String
        public var name: String?
        public var type: Twilio.Conversations.V2Participant.TypeValue?
        @Named("profileId")
        public var profileId: String?
        public var addresses: [Twilio.Conversations.V2Address]?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            conversationId: String,
            accountId: String,
            name: String? = nil,
            type: Twilio.Conversations.V2Participant.TypeValue? = nil,
            profileId: String? = nil,
            addresses: [Twilio.Conversations.V2Address]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.conversationId = conversationId
            self.accountId = accountId
            self.name = name
            self.type = type
            self.profileId = profileId
            self.addresses = addresses
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Twilio.Conversations.V2Participant.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HUMAN_AGENT": .humanAgent
            case "CUSTOMER": .customer
            case "AI_AGENT": .aiAgent
            case "AGENT": .agent
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .humanAgent: "HUMAN_AGENT"
        case .customer: "CUSTOMER"
        case .aiAgent: "AI_AGENT"
        case .agent: "AGENT"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Twilio.Conversations.V2Participant {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case humanAgent
        case customer
        case aiAgent
        case agent
        case unknown
        case other(String)
    }
}
