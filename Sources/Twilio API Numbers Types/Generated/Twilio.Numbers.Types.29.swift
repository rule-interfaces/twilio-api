public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Numbers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2RegulatoryComplianceRegulation: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var friendlyName: String?
        public var isoCountry: String?
        public var numberType: String?
        public var endUserType: Twilio.Numbers.V2RegulatoryComplianceRegulation.EndUserType?
        public var requirements: JSON?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            sid: String? = nil,
            friendlyName: String? = nil,
            isoCountry: String? = nil,
            numberType: String? = nil,
            endUserType: Twilio.Numbers.V2RegulatoryComplianceRegulation.EndUserType? = nil,
            requirements: JSON? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.sid = sid
            self.friendlyName = friendlyName
            self.isoCountry = isoCountry
            self.numberType = numberType
            self.endUserType = endUserType
            self.requirements = requirements
            self.url = url
        }
    }
}

extension Twilio.Numbers.V2RegulatoryComplianceRegulation.EndUserType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "individual": .individual
            case "business": .business
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .individual: "individual"
        case .business: "business"
        case .other(let value): value
        }
    }
}

extension Twilio.Numbers.V2RegulatoryComplianceRegulation {
    public enum EndUserType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case individual
        case business
        case other(String)
    }
}
