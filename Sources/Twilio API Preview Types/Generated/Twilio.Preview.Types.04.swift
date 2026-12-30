public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Preview {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MarketplaceAvailableAddOnExtension: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var availableAddOnSid: String?
        public var friendlyName: String?
        public var productName: String?
        public var uniqueName: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            sid: String? = nil,
            availableAddOnSid: String? = nil,
            friendlyName: String? = nil,
            productName: String? = nil,
            uniqueName: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.sid = sid
            self.availableAddOnSid = availableAddOnSid
            self.friendlyName = friendlyName
            self.productName = productName
            self.uniqueName = uniqueName
            self.url = url
        }
    }
}
