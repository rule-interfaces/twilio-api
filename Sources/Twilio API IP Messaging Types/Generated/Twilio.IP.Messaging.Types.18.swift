public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.IP.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2ServiceUserChannel: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var serviceSid: String?
        public var channelSid: String?
        public var userSid: String?
        public var memberSid: String?
        public var status: Twilio.IP.Messaging.V2ServiceUserChannel.Status?
        public var lastConsumedMessageIndex: Int64?
        public var unreadMessagesCount: Int64?
        public var links: JSON?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var notificationLevel: Twilio.IP.Messaging.V2ServiceUserChannel.NotificationLevel?

        public init(
            accountSid: String? = nil,
            serviceSid: String? = nil,
            channelSid: String? = nil,
            userSid: String? = nil,
            memberSid: String? = nil,
            status: Twilio.IP.Messaging.V2ServiceUserChannel.Status? = nil,
            lastConsumedMessageIndex: Int64? = nil,
            unreadMessagesCount: Int64? = nil,
            links: JSON? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            notificationLevel: Twilio.IP.Messaging.V2ServiceUserChannel.NotificationLevel? = nil
        ) {
            self.accountSid = accountSid
            self.serviceSid = serviceSid
            self.channelSid = channelSid
            self.userSid = userSid
            self.memberSid = memberSid
            self.status = status
            self.lastConsumedMessageIndex = lastConsumedMessageIndex
            self.unreadMessagesCount = unreadMessagesCount
            self.links = links
            self.url = url
            self.notificationLevel = notificationLevel
        }
    }
}

extension Twilio.IP.Messaging.V2ServiceUserChannel.Status {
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

extension Twilio.IP.Messaging.V2ServiceUserChannel.NotificationLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "muted": .muted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .muted: "muted"
        case .other(let value): value
        }
    }
}

extension Twilio.IP.Messaging.V2ServiceUserChannel {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case joined
        case invited
        case notParticipating
        case other(String)
    }
}

extension Twilio.IP.Messaging.V2ServiceUserChannel {
    public enum NotificationLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case muted
        case other(String)
    }
}
