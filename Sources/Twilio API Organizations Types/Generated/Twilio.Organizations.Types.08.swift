public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Organizations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicApiAccountResponse: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var friendlyName: String?
        public var status: Twilio.Organizations.PublicApiAccountResponse.Status?
        public var ownerSid: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            accountSid: String? = nil,
            friendlyName: String? = nil,
            status: Twilio.Organizations.PublicApiAccountResponse.Status? = nil,
            ownerSid: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.accountSid = accountSid
            self.friendlyName = friendlyName
            self.status = status
            self.ownerSid = ownerSid
            self.dateCreated = dateCreated
        }
    }
}

extension Twilio.Organizations.PublicApiAccountResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "suspended": .suspended
            case "pending_closure": .pendingClosure
            case "closed": .closed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .suspended: "suspended"
        case .pendingClosure: "pending_closure"
        case .closed: "closed"
        case .other(let value): value
        }
    }
}

extension Twilio.Organizations.PublicApiAccountResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case suspended
        case pendingClosure
        case closed
        case other(String)
    }
}
