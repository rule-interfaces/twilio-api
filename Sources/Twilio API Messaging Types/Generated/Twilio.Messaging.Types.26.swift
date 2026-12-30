public import JSON
public import JSON_Macros

extension Twilio.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2ChannelsSenderProfile: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var about: String?
        public var address: String?
        public var description: String?
        public var logoUrl: String?
        public var bannerUrl: String?
        public var privacyUrl: String?
        public var termsOfServiceUrl: String?
        public var accentColor: String?
        public var useCase: Twilio.Messaging.V2ChannelsSenderProfile.UseCase?
        public var vertical: String?
        public var websites: JSON?
        public var emails: JSON?
        public var phoneNumbers: JSON?

        public init(
            name: String? = nil,
            about: String? = nil,
            address: String? = nil,
            description: String? = nil,
            logoUrl: String? = nil,
            bannerUrl: String? = nil,
            privacyUrl: String? = nil,
            termsOfServiceUrl: String? = nil,
            accentColor: String? = nil,
            useCase: Twilio.Messaging.V2ChannelsSenderProfile.UseCase? = nil,
            vertical: String? = nil,
            websites: JSON? = nil,
            emails: JSON? = nil,
            phoneNumbers: JSON? = nil
        ) {
            self.name = name
            self.about = about
            self.address = address
            self.description = description
            self.logoUrl = logoUrl
            self.bannerUrl = bannerUrl
            self.privacyUrl = privacyUrl
            self.termsOfServiceUrl = termsOfServiceUrl
            self.accentColor = accentColor
            self.useCase = useCase
            self.vertical = vertical
            self.websites = websites
            self.emails = emails
            self.phoneNumbers = phoneNumbers
        }
    }
}

extension Twilio.Messaging.V2ChannelsSenderProfile.UseCase {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROMOTIONAL": .promotional
            case "TRANSACTIONAL": .transactional
            case "OTP": .otp
            case "MULTI_USE": .multiUse
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .promotional: "PROMOTIONAL"
        case .transactional: "TRANSACTIONAL"
        case .otp: "OTP"
        case .multiUse: "MULTI_USE"
        case .other(let value): value
        }
    }
}

extension Twilio.Messaging.V2ChannelsSenderProfile {
    public enum UseCase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case promotional
        case transactional
        case otp
        case multiUse
        case other(String)
    }
}
