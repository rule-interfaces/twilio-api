public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Voice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DialingPermissionsCountryInstance: Hashable, Sendable, JSON.Coded {
        public var isoCode: String?
        public var name: String?
        public var continent: String?
        public var countryCodes: [String]?
        public var lowRiskNumbersEnabled: Bool?
        public var highRiskSpecialNumbersEnabled: Bool?
        public var highRiskTollfraudNumbersEnabled: Bool?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?

        public init(
            isoCode: String? = nil,
            name: String? = nil,
            continent: String? = nil,
            countryCodes: [String]? = nil,
            lowRiskNumbersEnabled: Bool? = nil,
            highRiskSpecialNumbersEnabled: Bool? = nil,
            highRiskTollfraudNumbersEnabled: Bool? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil
        ) {
            self.isoCode = isoCode
            self.name = name
            self.continent = continent
            self.countryCodes = countryCodes
            self.lowRiskNumbersEnabled = lowRiskNumbersEnabled
            self.highRiskSpecialNumbersEnabled = highRiskSpecialNumbersEnabled
            self.highRiskTollfraudNumbersEnabled = highRiskTollfraudNumbersEnabled
            self.url = url
            self.links = links
        }
    }
}
