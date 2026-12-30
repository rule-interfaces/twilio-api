public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Numbers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2AuthorizationDocumentDependentHostedNumberOrder: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var bulkHostingRequestSid: String?
        public var nextStep: String?
        public var accountSid: String?
        public var incomingPhoneNumberSid: String?
        public var addressSid: String?
        public var signingDocumentSid: String?
        public var phoneNumber: String?
        public var capabilities: Twilio.Numbers.V2AuthorizationDocumentDependentHostedNumberOrder.Capabilities?
        public var friendlyName: String?
        public var status: Twilio.Numbers.V2AuthorizationDocumentDependentHostedNumberOrder.Status?
        public var failureReason: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var email: String?
        public var ccEmails: [String]?
        public var contactTitle: String?
        public var contactPhoneNumber: String?

        public init(
            sid: String? = nil,
            bulkHostingRequestSid: String? = nil,
            nextStep: String? = nil,
            accountSid: String? = nil,
            incomingPhoneNumberSid: String? = nil,
            addressSid: String? = nil,
            signingDocumentSid: String? = nil,
            phoneNumber: String? = nil,
            capabilities: Twilio.Numbers.V2AuthorizationDocumentDependentHostedNumberOrder.Capabilities? = nil,
            friendlyName: String? = nil,
            status: Twilio.Numbers.V2AuthorizationDocumentDependentHostedNumberOrder.Status? = nil,
            failureReason: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            email: String? = nil,
            ccEmails: [String]? = nil,
            contactTitle: String? = nil,
            contactPhoneNumber: String? = nil
        ) {
            self.sid = sid
            self.bulkHostingRequestSid = bulkHostingRequestSid
            self.nextStep = nextStep
            self.accountSid = accountSid
            self.incomingPhoneNumberSid = incomingPhoneNumberSid
            self.addressSid = addressSid
            self.signingDocumentSid = signingDocumentSid
            self.phoneNumber = phoneNumber
            self.capabilities = capabilities
            self.friendlyName = friendlyName
            self.status = status
            self.failureReason = failureReason
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.email = email
            self.ccEmails = ccEmails
            self.contactTitle = contactTitle
            self.contactPhoneNumber = contactPhoneNumber
        }
    }
}

extension Twilio.Numbers.V2AuthorizationDocumentDependentHostedNumberOrder.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "received": .received
            case "verified": .verified
            case "pending-loa": .pendingLoa
            case "carrier-processing": .carrierProcessing
            case "completed": .completed
            case "failed": .failed
            case "action-required": .actionRequired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .received: "received"
        case .verified: "verified"
        case .pendingLoa: "pending-loa"
        case .carrierProcessing: "carrier-processing"
        case .completed: "completed"
        case .failed: "failed"
        case .actionRequired: "action-required"
        case .other(let value): value
        }
    }
}

extension Twilio.Numbers.V2AuthorizationDocumentDependentHostedNumberOrder {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Capabilities: Hashable, Sendable, JSON.Coded {
        public var mms: Bool?
        public var sms: Bool?
        public var voice: Bool?
        public var fax: Bool?

        public init(mms: Bool? = nil, sms: Bool? = nil, voice: Bool? = nil, fax: Bool? = nil) {
            self.mms = mms
            self.sms = sms
            self.voice = voice
            self.fax = fax
        }
    }
}

extension Twilio.Numbers.V2AuthorizationDocumentDependentHostedNumberOrder {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case received
        case verified
        case pendingLoa
        case carrierProcessing
        case completed
        case failed
        case actionRequired
        case other(String)
    }
}
