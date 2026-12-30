public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Preview {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MarketplaceAvailableAddOn: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var friendlyName: String?
        public var description: String?
        public var pricingType: String?
        public var configurationSchema: JSON?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?

        public init(
            sid: String? = nil,
            friendlyName: String? = nil,
            description: String? = nil,
            pricingType: String? = nil,
            configurationSchema: JSON? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil
        ) {
            self.sid = sid
            self.friendlyName = friendlyName
            self.description = description
            self.pricingType = pricingType
            self.configurationSchema = configurationSchema
            self.url = url
            self.links = links
        }
    }
}
