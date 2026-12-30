public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2ContentV1ContentAndApprovals: Hashable, Sendable, JSON.Coded {
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sid: String?
        public var accountSid: String?
        public var friendlyName: String?
        public var language: String?
        public var variables: JSON?
        public var types: JSON?
        public var approvalRequests: JSON?

        public init(
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sid: String? = nil,
            accountSid: String? = nil,
            friendlyName: String? = nil,
            language: String? = nil,
            variables: JSON? = nil,
            types: JSON? = nil,
            approvalRequests: JSON? = nil
        ) {
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.sid = sid
            self.accountSid = accountSid
            self.friendlyName = friendlyName
            self.language = language
            self.variables = variables
            self.types = types
            self.approvalRequests = approvalRequests
        }
    }
}
