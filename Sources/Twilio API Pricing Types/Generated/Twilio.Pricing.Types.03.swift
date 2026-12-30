public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Pricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1PhoneNumberCountry: Hashable, Sendable, JSON.Coded {
        public var country: String?
        public var isoCountry: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(country: String? = nil, isoCountry: String? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.country = country
            self.isoCountry = isoCountry
            self.url = url
        }
    }
}
