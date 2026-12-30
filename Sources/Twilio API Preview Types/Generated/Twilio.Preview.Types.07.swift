public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Preview {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MarketplaceInstalledAddOn: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var friendlyName: String?
        public var description: String?
        public var configuration: JSON?
        public var uniqueName: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            friendlyName: String? = nil,
            description: String? = nil,
            configuration: JSON? = nil,
            uniqueName: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.friendlyName = friendlyName
            self.description = description
            self.configuration = configuration
            self.uniqueName = uniqueName
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.url = url
            self.links = links
        }
    }
}
