public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Flex {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1InteractionChannelParticipant: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var type: Twilio.Flex.V1InteractionChannelParticipant.TypeValue?
        public var interactionSid: String?
        public var channelSid: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var routingProperties: JSON?

        public init(
            sid: String? = nil,
            type: Twilio.Flex.V1InteractionChannelParticipant.TypeValue? = nil,
            interactionSid: String? = nil,
            channelSid: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            routingProperties: JSON? = nil
        ) {
            self.sid = sid
            self.type = type
            self.interactionSid = interactionSid
            self.channelSid = channelSid
            self.url = url
            self.routingProperties = routingProperties
        }
    }
}

extension Twilio.Flex.V1InteractionChannelParticipant.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "supervisor": .supervisor
            case "customer": .customer
            case "external": .external
            case "agent": .agent
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .supervisor: "supervisor"
        case .customer: "customer"
        case .external: "external"
        case .agent: "agent"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Twilio.Flex.V1InteractionChannelParticipant {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case supervisor
        case customer
        case external
        case agent
        case unknown
        case other(String)
    }
}
