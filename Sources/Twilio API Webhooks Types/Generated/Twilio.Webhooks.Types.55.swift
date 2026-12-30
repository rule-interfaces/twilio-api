public import JSON
public import JSON_Macros

extension Twilio.Webhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InlineAuth: Hashable, Sendable, JSON.Coded {
        public let source: Twilio.Webhooks.InlineAuth.Source
        public var value: Twilio.Webhooks.InlineAuth.Value

        public init(value: Twilio.Webhooks.InlineAuth.Value) {
            self.value = value
            self.source = .inline
        }

        private init(source: Twilio.Webhooks.InlineAuth.Source, value: Twilio.Webhooks.InlineAuth.Value) {
            self.source = source
            self.value = value
        }
    }
}

extension Twilio.Webhooks.InlineAuth.Source {
    public var description: String { rawValue }
}

extension Twilio.Webhooks.InlineAuth.Value {
    public static var coder: Twilio.Webhooks.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["scheme"] == .string("OAUTH2") { return .oAuth2Credentials(try Twilio.Webhooks.OAuth2Credentials.coder.parse(json: json)) }
                if json.isObject && json["scheme"] == .string("BASIC") { return .basicCredentials(try Twilio.Webhooks.BasicCredentials.coder.parse(json: json)) }
                if json.isObject && json["scheme"] == .string("DIGEST") { return .digestCredentials(try Twilio.Webhooks.DigestCredentials.coder.parse(json: json)) }
                if json.isObject && json["scheme"] == .string("NONE") { return .noCredentials(try Twilio.Webhooks.NoCredentials.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .oAuth2Credentials(let value): try Twilio.Webhooks.OAuth2Credentials.coder.json(value)
                case .basicCredentials(let value): try Twilio.Webhooks.BasicCredentials.coder.json(value)
                case .digestCredentials(let value): try Twilio.Webhooks.DigestCredentials.coder.json(value)
                case .noCredentials(let value): try Twilio.Webhooks.NoCredentials.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Twilio.Webhooks.InlineAuth {
    public enum Source: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inline = "INLINE"
    }
}

extension Twilio.Webhooks.InlineAuth {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case oAuth2Credentials(Twilio.Webhooks.OAuth2Credentials)
        indirect case basicCredentials(Twilio.Webhooks.BasicCredentials)
        indirect case digestCredentials(Twilio.Webhooks.DigestCredentials)
        indirect case noCredentials(Twilio.Webhooks.NoCredentials)
        case other(JSON)
    }
}
