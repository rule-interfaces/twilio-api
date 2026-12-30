public import JSON
public import JSON_Macros

extension Twilio.IP.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1ServiceUserChannel: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var serviceSid: String?
        public var channelSid: String?
        public var memberSid: String?
        public var status: Twilio.IP.Messaging.V1ServiceUserChannel.Status?
        public var lastConsumedMessageIndex: Int64?
        public var unreadMessagesCount: Int64?
        public var links: JSON?

        public init(
            accountSid: String? = nil,
            serviceSid: String? = nil,
            channelSid: String? = nil,
            memberSid: String? = nil,
            status: Twilio.IP.Messaging.V1ServiceUserChannel.Status? = nil,
            lastConsumedMessageIndex: Int64? = nil,
            unreadMessagesCount: Int64? = nil,
            links: JSON? = nil
        ) {
            self.accountSid = accountSid
            self.serviceSid = serviceSid
            self.channelSid = channelSid
            self.memberSid = memberSid
            self.status = status
            self.lastConsumedMessageIndex = lastConsumedMessageIndex
            self.unreadMessagesCount = unreadMessagesCount
            self.links = links
        }
    }
}

extension Twilio.IP.Messaging.V1ServiceUserChannel.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "joined": .joined
            case "invited": .invited
            case "not_participating": .notParticipating
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .joined: "joined"
        case .invited: "invited"
        case .notParticipating: "not_participating"
        case .other(let value): value
        }
    }
}

extension Twilio.IP.Messaging.V1ServiceUserChannel {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case joined
        case invited
        case notParticipating
        case other(String)
    }
}
