public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Numbers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2RegulatoryComplianceSupportingDocument: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var friendlyName: String?
        public var mimeType: String?
        public var status: Twilio.Numbers.V2RegulatoryComplianceSupportingDocument.Status?
        public var failureReason: String?
        public var errors: [JSON]?
        public var type: String?
        public var attributes: JSON?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            friendlyName: String? = nil,
            mimeType: String? = nil,
            status: Twilio.Numbers.V2RegulatoryComplianceSupportingDocument.Status? = nil,
            failureReason: String? = nil,
            errors: [JSON]? = nil,
            type: String? = nil,
            attributes: JSON? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.friendlyName = friendlyName
            self.mimeType = mimeType
            self.status = status
            self.failureReason = failureReason
            self.errors = errors
            self.type = type
            self.attributes = attributes
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.url = url
        }
    }
}

extension Twilio.Numbers.V2RegulatoryComplianceSupportingDocument.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "pending-review": .pendingReview
            case "rejected": .rejected
            case "approved": .approved
            case "expired": .expired
            case "provisionally-approved": .provisionallyApproved
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .pendingReview: "pending-review"
        case .rejected: "rejected"
        case .approved: "approved"
        case .expired: "expired"
        case .provisionallyApproved: "provisionally-approved"
        case .other(let value): value
        }
    }
}

extension Twilio.Numbers.V2RegulatoryComplianceSupportingDocument {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case pendingReview
        case rejected
        case approved
        case expired
        case provisionallyApproved
        case other(String)
    }
}
