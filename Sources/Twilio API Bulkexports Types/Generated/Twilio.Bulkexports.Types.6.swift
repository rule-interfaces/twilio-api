public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Bulkexports {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Export: Hashable, Sendable, JSON.Coded {
        public var resourceType: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?

        public init(resourceType: String? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, links: JSON? = nil) {
            self.resourceType = resourceType
            self.url = url
            self.links = links
        }
    }
}
