public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Preview {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MarketplaceInstalledAddOnExtension: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var installedAddOnSid: String?
        public var friendlyName: String?
        public var productName: String?
        public var uniqueName: String?
        public var enabled: Bool?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            sid: String? = nil,
            installedAddOnSid: String? = nil,
            friendlyName: String? = nil,
            productName: String? = nil,
            uniqueName: String? = nil,
            enabled: Bool? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.sid = sid
            self.installedAddOnSid = installedAddOnSid
            self.friendlyName = friendlyName
            self.productName = productName
            self.uniqueName = uniqueName
            self.enabled = enabled
            self.url = url
        }
    }
}
