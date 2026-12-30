public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2FlowExecution: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var flowSid: String?
        public var contactChannelAddress: String?
        public var contactSid: String?
        public var flowVersion: Int64?
        public var context: JSON?
        public var status: Twilio.Studio.V2FlowExecution.Status?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var initiatedBy: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            flowSid: String? = nil,
            contactChannelAddress: String? = nil,
            contactSid: String? = nil,
            flowVersion: Int64? = nil,
            context: JSON? = nil,
            status: Twilio.Studio.V2FlowExecution.Status? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            initiatedBy: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.flowSid = flowSid
            self.contactChannelAddress = contactChannelAddress
            self.contactSid = contactSid
            self.flowVersion = flowVersion
            self.context = context
            self.status = status
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.initiatedBy = initiatedBy
            self.url = url
            self.links = links
        }
    }
}

extension Twilio.Studio.V2FlowExecution.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "ended": .ended
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .ended: "ended"
        case .other(let value): value
        }
    }
}

extension Twilio.Studio.V2FlowExecution {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case ended
        case other(String)
    }
}
