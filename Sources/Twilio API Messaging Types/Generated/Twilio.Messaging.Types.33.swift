public import JSON
public import JSON_Macros

extension Twilio.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2ChannelsSenderProfileGenericResponse: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var about: String?
        public var address: String?
        public var description: String?
        public var logoUrl: String?
        public var bannerUrl: String?
        public var privacyUrl: String?
        public var termsOfServiceUrl: String?
        public var accentColor: String?
        public var useCase: Twilio.Messaging.V2ChannelsSenderProfileGenericResponse.UseCase?
        public var vertical: String?
        public var websites: [Twilio.Messaging.V2ChannelsSenderProfileGenericResponse.Websites]?
        public var emails: [Twilio.Messaging.V2ChannelsSenderProfileGenericResponse.Emails]?
        public var phoneNumbers: [Twilio.Messaging.V2ChannelsSenderProfileGenericResponse.PhoneNumbers]?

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
            useCase: Twilio.Messaging.V2ChannelsSenderProfileGenericResponse.UseCase? = nil,
            vertical: String? = nil,
            websites: [Twilio.Messaging.V2ChannelsSenderProfileGenericResponse.Websites]? = nil,
            emails: [Twilio.Messaging.V2ChannelsSenderProfileGenericResponse.Emails]? = nil,
            phoneNumbers: [Twilio.Messaging.V2ChannelsSenderProfileGenericResponse.PhoneNumbers]? = nil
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

extension Twilio.Messaging.V2ChannelsSenderProfileGenericResponse.UseCase {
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

extension Twilio.Messaging.V2ChannelsSenderProfileGenericResponse {
    public enum UseCase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case promotional
        case transactional
        case otp
        case multiUse
        case other(String)
    }
}

extension Twilio.Messaging.V2ChannelsSenderProfileGenericResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Websites: Hashable, Sendable, JSON.Coded {
        public var website: String?
        public var label: String?

        public init(website: String? = nil, label: String? = nil) {
            self.website = website
            self.label = label
        }
    }
}

extension Twilio.Messaging.V2ChannelsSenderProfileGenericResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Emails: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var label: String?

        public init(email: String? = nil, label: String? = nil) {
            self.email = email
            self.label = label
        }
    }
}

extension Twilio.Messaging.V2ChannelsSenderProfileGenericResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PhoneNumbers: Hashable, Sendable, JSON.Coded {
        public var phoneNumber: String?
        public var label: String?

        public init(phoneNumber: String? = nil, label: String? = nil) {
            self.phoneNumber = phoneNumber
            self.label = label
        }
    }
}
