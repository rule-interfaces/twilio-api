public import Coder
public import Email
import Email_JSON
public import JSON
public import JSON_Macros

extension Twilio.Numbers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1PortingLosingCarrierInformation: Hashable, Sendable, JSON.Coded {
        public var customerName: String
        public var authorizedRepresentative: String
        public var authorizedRepresentativeEmail: Coder::Coder.Text<Email::Email.Address>
        public var accountNumber: String?
        public var accountTelephoneNumber: String?
        public var addressSid: String?
        public var address: Twilio.Numbers.V1PortingAddress?
        public var customerType: Twilio.Numbers.V1PortingLosingCarrierInformation.CustomerType?
        public var authorizedRepresentativeKatakana: String?
        public var subMunicipality: String?
        public var building: String?
        public var katakanaName: String?

        public init(
            customerName: String,
            authorizedRepresentative: String,
            authorizedRepresentativeEmail: Coder::Coder.Text<Email::Email.Address>,
            accountNumber: String? = nil,
            accountTelephoneNumber: String? = nil,
            addressSid: String? = nil,
            address: Twilio.Numbers.V1PortingAddress? = nil,
            customerType: Twilio.Numbers.V1PortingLosingCarrierInformation.CustomerType? = nil,
            authorizedRepresentativeKatakana: String? = nil,
            subMunicipality: String? = nil,
            building: String? = nil,
            katakanaName: String? = nil
        ) {
            self.customerName = customerName
            self.authorizedRepresentative = authorizedRepresentative
            self.authorizedRepresentativeEmail = authorizedRepresentativeEmail
            self.accountNumber = accountNumber
            self.accountTelephoneNumber = accountTelephoneNumber
            self.addressSid = addressSid
            self.address = address
            self.customerType = customerType
            self.authorizedRepresentativeKatakana = authorizedRepresentativeKatakana
            self.subMunicipality = subMunicipality
            self.building = building
            self.katakanaName = katakanaName
        }
    }
}

extension Twilio.Numbers.V1PortingLosingCarrierInformation.CustomerType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Business": .business
            case "Individual": .individual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .business: "Business"
        case .individual: "Individual"
        case .other(let value): value
        }
    }
}

extension Twilio.Numbers.V1PortingLosingCarrierInformation {
    public enum CustomerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case business
        case individual
        case other(String)
    }
}
