public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Numbers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2RegulatoryComplianceBundle: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var regulationSid: String?
        public var friendlyName: String?
        public var status: Twilio.Numbers.V2RegulatoryComplianceBundle.Status?
        public var validUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var email: String?
        public var statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            regulationSid: String? = nil,
            friendlyName: String? = nil,
            status: Twilio.Numbers.V2RegulatoryComplianceBundle.Status? = nil,
            validUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            email: String? = nil,
            statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.regulationSid = regulationSid
            self.friendlyName = friendlyName
            self.status = status
            self.validUntil = validUntil
            self.email = email
            self.statusCallback = statusCallback
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.url = url
            self.links = links
        }
    }
}

extension Twilio.Numbers.V2RegulatoryComplianceBundle.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "pending-review": .pendingReview
            case "in-review": .inReview
            case "twilio-rejected": .twilioRejected
            case "twilio-approved": .twilioApproved
            case "provisionally-approved": .provisionallyApproved
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .pendingReview: "pending-review"
        case .inReview: "in-review"
        case .twilioRejected: "twilio-rejected"
        case .twilioApproved: "twilio-approved"
        case .provisionallyApproved: "provisionally-approved"
        case .other(let value): value
        }
    }
}

extension Twilio.Numbers.V2RegulatoryComplianceBundle {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case pendingReview
        case inReview
        case twilioRejected
        case twilioApproved
        case provisionallyApproved
        case other(String)
    }
}
