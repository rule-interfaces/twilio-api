public import JSON
public import JSON_Macros

extension Twilio.Webhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostInlineAuth: Hashable, Sendable, JSON.Coded {
        public let source: Twilio.Webhooks.PostInlineAuth.Source
        public var value: Twilio.Webhooks.PostInlineAuth.Value

        public init(value: Twilio.Webhooks.PostInlineAuth.Value) {
            self.value = value
            self.source = .inline
        }

        private init(source: Twilio.Webhooks.PostInlineAuth.Source, value: Twilio.Webhooks.PostInlineAuth.Value) {
            self.source = source
            self.value = value
        }
    }
}

extension Twilio.Webhooks.PostInlineAuth.Source {
    public var description: String { rawValue }
}

extension Twilio.Webhooks.PostInlineAuth.Value {
    public static var coder: Twilio.Webhooks.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["scheme"] == .string("OAUTH2") { return .postOAuth2Credentials(try Twilio.Webhooks.PostOAuth2Credentials.coder.parse(json: json)) }
                if json.isObject && json["scheme"] == .string("BASIC") { return .postBasicCredentials(try Twilio.Webhooks.PostBasicCredentials.coder.parse(json: json)) }
                if json.isObject && json["scheme"] == .string("DIGEST") { return .postDigestCredentials(try Twilio.Webhooks.PostDigestCredentials.coder.parse(json: json)) }
                if json.isObject && json["scheme"] == .string("NONE") { return .noCredentials(try Twilio.Webhooks.NoCredentials.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .postOAuth2Credentials(let value): try Twilio.Webhooks.PostOAuth2Credentials.coder.json(value)
                case .postBasicCredentials(let value): try Twilio.Webhooks.PostBasicCredentials.coder.json(value)
                case .postDigestCredentials(let value): try Twilio.Webhooks.PostDigestCredentials.coder.json(value)
                case .noCredentials(let value): try Twilio.Webhooks.NoCredentials.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Twilio.Webhooks.PostInlineAuth {
    public enum Source: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inline = "INLINE"
    }
}

extension Twilio.Webhooks.PostInlineAuth {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case postOAuth2Credentials(Twilio.Webhooks.PostOAuth2Credentials)
        indirect case postBasicCredentials(Twilio.Webhooks.PostBasicCredentials)
        indirect case postDigestCredentials(Twilio.Webhooks.PostDigestCredentials)
        indirect case noCredentials(Twilio.Webhooks.NoCredentials)
        case other(JSON)
    }
}
