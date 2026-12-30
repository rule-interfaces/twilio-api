public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Frontline {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var identity: String?
        public var friendlyName: String?
        public var avatar: String?
        public var state: Twilio.Frontline.User.State?
        public var isAvailable: Bool?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            sid: String? = nil,
            identity: String? = nil,
            friendlyName: String? = nil,
            avatar: String? = nil,
            state: Twilio.Frontline.User.State? = nil,
            isAvailable: Bool? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.sid = sid
            self.identity = identity
            self.friendlyName = friendlyName
            self.avatar = avatar
            self.state = state
            self.isAvailable = isAvailable
            self.url = url
        }
    }
}

extension Twilio.Frontline.User.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "deactivated": .deactivated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .deactivated: "deactivated"
        case .other(let value): value
        }
    }
}

extension Twilio.Frontline.User {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case deactivated
        case other(String)
    }
}
