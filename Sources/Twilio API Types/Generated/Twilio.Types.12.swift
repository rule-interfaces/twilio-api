public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio

extension Twilio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AvailablePhoneNumberCountry: Hashable, Sendable, JSON.Coded {
        public var countryCode: String?
        public var country: String?
        public var uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var beta: Bool?
        public var subresourceUris: JSON?

        public init(countryCode: String? = nil, country: String? = nil, uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, beta: Bool? = nil, subresourceUris: JSON? = nil) {
            self.countryCode = countryCode
            self.country = country
            self.uri = uri
            self.beta = beta
            self.subresourceUris = subresourceUris
        }
    }
}
