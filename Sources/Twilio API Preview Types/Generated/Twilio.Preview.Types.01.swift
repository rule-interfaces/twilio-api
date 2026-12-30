public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Preview {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostedNumbersAuthorizationDocumentDependentHostedNumberOrder: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var incomingPhoneNumberSid: String?
        public var addressSid: String?
        public var signingDocumentSid: String?
        public var phoneNumber: String?
        public var capabilities: Twilio.Preview.HostedNumbersAuthorizationDocumentDependentHostedNumberOrder.Capabilities?
        public var friendlyName: String?
        public var uniqueName: String?
        public var status: Twilio.Preview.HostedNumbersAuthorizationDocumentDependentHostedNumberOrder.Status?
        public var failureReason: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var verificationAttempts: Int64?
        public var email: String?
        public var ccEmails: [String]?
        public var verificationType: Twilio.Preview.HostedNumbersAuthorizationDocumentDependentHostedNumberOrder.VerificationType?
        public var verificationDocumentSid: String?
        public var `extension`: String?
        public var callDelay: Int64?
        public var verificationCode: String?
        public var verificationCallSids: [String]?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            incomingPhoneNumberSid: String? = nil,
            addressSid: String? = nil,
            signingDocumentSid: String? = nil,
            phoneNumber: String? = nil,
            capabilities: Twilio.Preview.HostedNumbersAuthorizationDocumentDependentHostedNumberOrder.Capabilities? = nil,
            friendlyName: String? = nil,
            uniqueName: String? = nil,
            status: Twilio.Preview.HostedNumbersAuthorizationDocumentDependentHostedNumberOrder.Status? = nil,
            failureReason: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            verificationAttempts: Int64? = nil,
            email: String? = nil,
            ccEmails: [String]? = nil,
            verificationType: Twilio.Preview.HostedNumbersAuthorizationDocumentDependentHostedNumberOrder.VerificationType? = nil,
            verificationDocumentSid: String? = nil,
            extension: String? = nil,
            callDelay: Int64? = nil,
            verificationCode: String? = nil,
            verificationCallSids: [String]? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.incomingPhoneNumberSid = incomingPhoneNumberSid
            self.addressSid = addressSid
            self.signingDocumentSid = signingDocumentSid
            self.phoneNumber = phoneNumber
            self.capabilities = capabilities
            self.friendlyName = friendlyName
            self.uniqueName = uniqueName
            self.status = status
            self.failureReason = failureReason
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.verificationAttempts = verificationAttempts
            self.email = email
            self.ccEmails = ccEmails
            self.verificationType = verificationType
            self.verificationDocumentSid = verificationDocumentSid
            self.`extension` = `extension`
            self.callDelay = callDelay
            self.verificationCode = verificationCode
            self.verificationCallSids = verificationCallSids
        }
    }
}

extension Twilio.Preview.HostedNumbersAuthorizationDocumentDependentHostedNumberOrder.Status {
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

extension Twilio.Preview.HostedNumbersAuthorizationDocumentDependentHostedNumberOrder.VerificationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "phone-call": .phoneCall
            case "phone-bill": .phoneBill
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .phoneCall: "phone-call"
        case .phoneBill: "phone-bill"
        case .other(let value): value
        }
    }
}

extension Twilio.Preview.HostedNumbersAuthorizationDocumentDependentHostedNumberOrder {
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

extension Twilio.Preview.HostedNumbersAuthorizationDocumentDependentHostedNumberOrder {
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

extension Twilio.Preview.HostedNumbersAuthorizationDocumentDependentHostedNumberOrder {
    public enum VerificationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case phoneCall
        case phoneBill
        case other(String)
    }
}
