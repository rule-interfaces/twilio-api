public import JSON
public import JSON_Macros
public import Twilio

extension Twilio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Token: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var dateCreated: String?
        public var dateUpdated: String?
        public var iceServers: [Twilio.Token.IceServers]?
        public var password: String?
        public var ttl: String?
        public var username: String?

        public init(
            accountSid: String? = nil,
            dateCreated: String? = nil,
            dateUpdated: String? = nil,
            iceServers: [Twilio.Token.IceServers]? = nil,
            password: String? = nil,
            ttl: String? = nil,
            username: String? = nil
        ) {
            self.accountSid = accountSid
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.iceServers = iceServers
            self.password = password
            self.ttl = ttl
            self.username = username
        }
    }
}

extension Twilio.Token {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IceServers: Hashable, Sendable, JSON.Coded {
        public var credential: String?
        public var username: String?
        public var url: String?
        public var urls: String?

        public init(credential: String? = nil, username: String? = nil, url: String? = nil, urls: String? = nil) {
            self.credential = credential
            self.username = username
            self.url = url
            self.urls = urls
        }
    }
}
