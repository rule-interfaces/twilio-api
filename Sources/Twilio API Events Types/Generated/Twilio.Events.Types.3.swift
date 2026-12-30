public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Events {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Schema: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?
        public var latestVersionDateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var latestVersion: Int64?

        public init(
            id: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil,
            latestVersionDateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            latestVersion: Int64? = nil
        ) {
            self.id = id
            self.url = url
            self.links = links
            self.latestVersionDateCreated = latestVersionDateCreated
            self.latestVersion = latestVersion
        }
    }
}
