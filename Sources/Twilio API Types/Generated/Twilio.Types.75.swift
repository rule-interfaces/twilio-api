public import JSON
public import JSON_Macros
public import Twilio

extension Twilio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Account: Hashable, Sendable, JSON.Coded {
        public var authToken: String?
        public var dateCreated: String?
        public var dateUpdated: String?
        public var friendlyName: String?
        public var ownerAccountSid: String?
        public var sid: String?
        public var status: Twilio.Account.Status?
        public var subresourceUris: JSON?
        public var type: Twilio.Account.TypeValue?
        public var uri: String?

        public init(
            authToken: String? = nil,
            dateCreated: String? = nil,
            dateUpdated: String? = nil,
            friendlyName: String? = nil,
            ownerAccountSid: String? = nil,
            sid: String? = nil,
            status: Twilio.Account.Status? = nil,
            subresourceUris: JSON? = nil,
            type: Twilio.Account.TypeValue? = nil,
            uri: String? = nil
        ) {
            self.authToken = authToken
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.friendlyName = friendlyName
            self.ownerAccountSid = ownerAccountSid
            self.sid = sid
            self.status = status
            self.subresourceUris = subresourceUris
            self.type = type
            self.uri = uri
        }
    }
}

extension Twilio.Account.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "suspended": .suspended
            case "closed": .closed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .suspended: "suspended"
        case .closed: "closed"
        case .other(let value): value
        }
    }
}

extension Twilio.Account.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Trial": .trial
            case "Full": .full
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .trial: "Trial"
        case .full: "Full"
        case .other(let value): value
        }
    }
}

extension Twilio.Account {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case suspended
        case closed
        case other(String)
    }
}

extension Twilio.Account {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trial
        case full
        case other(String)
    }
}
