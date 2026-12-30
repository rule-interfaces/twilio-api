public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Numbers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2HostedNumberOrder: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var incomingPhoneNumberSid: String?
        public var addressSid: String?
        public var signingDocumentSid: String?
        public var phoneNumber: String?
        public var capabilities: Twilio.Numbers.V2HostedNumberOrder.Capabilities?
        public var friendlyName: String?
        public var status: Twilio.Numbers.V2HostedNumberOrder.Status?
        public var failureReason: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var email: String?
        public var ccEmails: [String]?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var contactTitle: String?
        public var contactPhoneNumber: String?
        public var bulkHostingRequestSid: String?
        public var nextStep: String?
        public var verificationAttempts: Int64?
        public var verificationCallSids: [String]?
        public var verificationCallDelay: Int64?
        public var verificationCallExtension: String?
        public var verificationCode: String?
        public var verificationType: String?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            incomingPhoneNumberSid: String? = nil,
            addressSid: String? = nil,
            signingDocumentSid: String? = nil,
            phoneNumber: String? = nil,
            capabilities: Twilio.Numbers.V2HostedNumberOrder.Capabilities? = nil,
            friendlyName: String? = nil,
            status: Twilio.Numbers.V2HostedNumberOrder.Status? = nil,
            failureReason: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            email: String? = nil,
            ccEmails: [String]? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            contactTitle: String? = nil,
            contactPhoneNumber: String? = nil,
            bulkHostingRequestSid: String? = nil,
            nextStep: String? = nil,
            verificationAttempts: Int64? = nil,
            verificationCallSids: [String]? = nil,
            verificationCallDelay: Int64? = nil,
            verificationCallExtension: String? = nil,
            verificationCode: String? = nil,
            verificationType: String? = nil
        ) {
            self.sid = sid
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
            self.url = url
            self.contactTitle = contactTitle
            self.contactPhoneNumber = contactPhoneNumber
            self.bulkHostingRequestSid = bulkHostingRequestSid
            self.nextStep = nextStep
            self.verificationAttempts = verificationAttempts
            self.verificationCallSids = verificationCallSids
            self.verificationCallDelay = verificationCallDelay
            self.verificationCallExtension = verificationCallExtension
            self.verificationCode = verificationCode
            self.verificationType = verificationType
        }
    }
}

extension Twilio.Numbers.V2HostedNumberOrder.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "twilio-processing": .twilioProcessing
            case "received": .received
            case "pending-verification": .pendingVerification
            case "verified": .verified
            case "pending-loa": .pendingLoa
            case "carrier-processing": .carrierProcessing
            case "testing": .testing
            case "completed": .completed
            case "failed": .failed
            case "action-required": .actionRequired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .twilioProcessing: "twilio-processing"
        case .received: "received"
        case .pendingVerification: "pending-verification"
        case .verified: "verified"
        case .pendingLoa: "pending-loa"
        case .carrierProcessing: "carrier-processing"
        case .testing: "testing"
        case .completed: "completed"
        case .failed: "failed"
        case .actionRequired: "action-required"
        case .other(let value): value
        }
    }
}

extension Twilio.Numbers.V2HostedNumberOrder {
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

extension Twilio.Numbers.V2HostedNumberOrder {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case twilioProcessing
        case received
        case pendingVerification
        case verified
        case pendingLoa
        case carrierProcessing
        case testing
        case completed
        case failed
        case actionRequired
        case other(String)
    }
}
