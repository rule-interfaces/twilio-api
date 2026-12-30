public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Trusthub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SupportingDocument: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var friendlyName: String?
        public var mimeType: String?
        public var status: Twilio.Trusthub.SupportingDocument.Status?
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
            status: Twilio.Trusthub.SupportingDocument.Status? = nil,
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
            self.type = type
            self.attributes = attributes
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.url = url
        }
    }
}

extension Twilio.Trusthub.SupportingDocument.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DRAFT": .draft
            case "PENDING_REVIEW": .pendingReview
            case "REJECTED": .rejected
            case "APPROVED": .approved
            case "EXPIRED": .expired
            case "PROVISIONALLY_APPROVED": .provisionallyApproved
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "DRAFT"
        case .pendingReview: "PENDING_REVIEW"
        case .rejected: "REJECTED"
        case .approved: "APPROVED"
        case .expired: "EXPIRED"
        case .provisionallyApproved: "PROVISIONALLY_APPROVED"
        case .other(let value): value
        }
    }
}

extension Twilio.Trusthub.SupportingDocument {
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
