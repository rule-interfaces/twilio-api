public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Supersim {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkAccessProfileNetwork: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var networkAccessProfileSid: String?
        public var friendlyName: String?
        public var isoCountry: String?
        public var identifiers: [JSON]?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            sid: String? = nil,
            networkAccessProfileSid: String? = nil,
            friendlyName: String? = nil,
            isoCountry: String? = nil,
            identifiers: [JSON]? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.sid = sid
            self.networkAccessProfileSid = networkAccessProfileSid
            self.friendlyName = friendlyName
            self.isoCountry = isoCountry
            self.identifiers = identifiers
            self.url = url
        }
    }
}
