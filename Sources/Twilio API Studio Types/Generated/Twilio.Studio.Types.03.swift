public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1FlowEngagementStep: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var flowSid: String?
        public var engagementSid: String?
        public var name: String?
        public var context: JSON?
        public var parentStepSid: String?
        public var transitionedFrom: String?
        public var transitionedTo: String?
        public var type: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            flowSid: String? = nil,
            engagementSid: String? = nil,
            name: String? = nil,
            context: JSON? = nil,
            parentStepSid: String? = nil,
            transitionedFrom: String? = nil,
            transitionedTo: String? = nil,
            type: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.flowSid = flowSid
            self.engagementSid = engagementSid
            self.name = name
            self.context = context
            self.parentStepSid = parentStepSid
            self.transitionedFrom = transitionedFrom
            self.transitionedTo = transitionedTo
            self.type = type
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.url = url
            self.links = links
        }
    }
}
