public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LegacyContent: Hashable, Sendable, JSON.Coded {
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sid: String?
        public var accountSid: String?
        public var friendlyName: String?
        public var language: String?
        public var variables: JSON?
        public var types: JSON?
        public var legacyTemplateName: String?
        public var legacyBody: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sid: String? = nil,
            accountSid: String? = nil,
            friendlyName: String? = nil,
            language: String? = nil,
            variables: JSON? = nil,
            types: JSON? = nil,
            legacyTemplateName: String? = nil,
            legacyBody: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.sid = sid
            self.accountSid = accountSid
            self.friendlyName = friendlyName
            self.language = language
            self.variables = variables
            self.types = types
            self.legacyTemplateName = legacyTemplateName
            self.legacyBody = legacyBody
            self.url = url
        }
    }
}
