public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Lookups {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PhoneNumber: Hashable, Sendable, JSON.Coded {
        public var callerName: JSON?
        public var countryCode: String?
        public var phoneNumber: String?
        public var nationalFormat: String?
        public var carrier: JSON?
        public var addOns: JSON?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            callerName: JSON? = nil,
            countryCode: String? = nil,
            phoneNumber: String? = nil,
            nationalFormat: String? = nil,
            carrier: JSON? = nil,
            addOns: JSON? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.callerName = callerName
            self.countryCode = countryCode
            self.phoneNumber = phoneNumber
            self.nationalFormat = nationalFormat
            self.carrier = carrier
            self.addOns = addOns
            self.url = url
        }
    }
}
