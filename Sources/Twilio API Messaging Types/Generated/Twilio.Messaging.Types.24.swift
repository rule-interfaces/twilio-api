public import JSON
public import JSON_Macros

extension Twilio.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2ChannelsSenderConfiguration: Hashable, Sendable, JSON.Coded {
        public var wabaId: String?
        public var verificationMethod: Twilio.Messaging.V2ChannelsSenderConfiguration.VerificationMethod?
        public var verificationCode: String?
        public var voiceApplicationSid: String?
        public var accountType: Twilio.Messaging.V2ChannelsSenderConfiguration.AccountType?
        public var userAccessToken: String?

        public init(
            wabaId: String? = nil,
            verificationMethod: Twilio.Messaging.V2ChannelsSenderConfiguration.VerificationMethod? = nil,
            verificationCode: String? = nil,
            voiceApplicationSid: String? = nil,
            accountType: Twilio.Messaging.V2ChannelsSenderConfiguration.AccountType? = nil,
            userAccessToken: String? = nil
        ) {
            self.wabaId = wabaId
            self.verificationMethod = verificationMethod
            self.verificationCode = verificationCode
            self.voiceApplicationSid = voiceApplicationSid
            self.accountType = accountType
            self.userAccessToken = userAccessToken
        }
    }
}

extension Twilio.Messaging.V2ChannelsSenderConfiguration.VerificationMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sms": .sms
            case "voice": .voice
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sms: "sms"
        case .voice: "voice"
        case .other(let value): value
        }
    }
}

extension Twilio.Messaging.V2ChannelsSenderConfiguration.AccountType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ISV": .isv
            case "ISVSubAccount": .isvSubAccount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .isv: "ISV"
        case .isvSubAccount: "ISVSubAccount"
        case .other(let value): value
        }
    }
}

extension Twilio.Messaging.V2ChannelsSenderConfiguration {
    public enum VerificationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sms
        case voice
        case other(String)
    }
}

extension Twilio.Messaging.V2ChannelsSenderConfiguration {
    public enum AccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case isv
        case isvSubAccount
        case other(String)
    }
}
