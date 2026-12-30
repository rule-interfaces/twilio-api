public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Numbers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1BulkEligibility: Hashable, Sendable, JSON.Coded {
        public var requestId: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var results: [JSON]?
        public var friendlyName: String?
        public var status: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateCompleted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            requestId: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            results: [JSON]? = nil,
            friendlyName: String? = nil,
            status: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateCompleted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.requestId = requestId
            self.url = url
            self.results = results
            self.friendlyName = friendlyName
            self.status = status
            self.dateCreated = dateCreated
            self.dateCompleted = dateCompleted
        }
    }
}
