public import JSON

extension Twilio.Webhooks {
    public enum SignatureSetting: Hashable, Sendable, JSON.Coded {
        indirect case sharedKeySignature(Twilio.Webhooks.SharedKeySignature)
        indirect case accountAuthTokenSignature(Twilio.Webhooks.AccountAuthTokenSignature)
        indirect case noSignature(Twilio.Webhooks.NoSignature)
        case other(JSON)
    }
}

extension Twilio.Webhooks.SignatureSetting {
    public static var coder: Twilio.Webhooks.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("SHARED_KEY") { return .sharedKeySignature(try Twilio.Webhooks.SharedKeySignature.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ACCOUNT_AUTH_TOKEN") { return .accountAuthTokenSignature(try Twilio.Webhooks.AccountAuthTokenSignature.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("NONE") { return .noSignature(try Twilio.Webhooks.NoSignature.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .sharedKeySignature(let value): try Twilio.Webhooks.SharedKeySignature.coder.json(value)
                case .accountAuthTokenSignature(let value): try Twilio.Webhooks.AccountAuthTokenSignature.coder.json(value)
                case .noSignature(let value): try Twilio.Webhooks.NoSignature.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
