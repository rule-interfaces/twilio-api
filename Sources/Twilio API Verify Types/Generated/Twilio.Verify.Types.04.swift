public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Verify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceEntityChallenge: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var serviceSid: String?
        public var entitySid: String?
        public var identity: String?
        public var factorSid: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateResponded: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expirationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: Twilio.Verify.ServiceEntityChallenge.Status?
        public var respondedReason: Twilio.Verify.ServiceEntityChallenge.RespondedReason?
        public var details: JSON?
        public var hiddenDetails: JSON?
        public var metadata: JSON?
        public var factorType: Twilio.Verify.ServiceEntityChallenge.FactorType?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            serviceSid: String? = nil,
            entitySid: String? = nil,
            identity: String? = nil,
            factorSid: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateResponded: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expirationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: Twilio.Verify.ServiceEntityChallenge.Status? = nil,
            respondedReason: Twilio.Verify.ServiceEntityChallenge.RespondedReason? = nil,
            details: JSON? = nil,
            hiddenDetails: JSON? = nil,
            metadata: JSON? = nil,
            factorType: Twilio.Verify.ServiceEntityChallenge.FactorType? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.serviceSid = serviceSid
            self.entitySid = entitySid
            self.identity = identity
            self.factorSid = factorSid
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.dateResponded = dateResponded
            self.expirationDate = expirationDate
            self.status = status
            self.respondedReason = respondedReason
            self.details = details
            self.hiddenDetails = hiddenDetails
            self.metadata = metadata
            self.factorType = factorType
            self.url = url
            self.links = links
        }
    }
}

extension Twilio.Verify.ServiceEntityChallenge.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "expired": .expired
            case "approved": .approved
            case "denied": .denied
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .expired: "expired"
        case .approved: "approved"
        case .denied: "denied"
        case .other(let value): value
        }
    }
}

extension Twilio.Verify.ServiceEntityChallenge.RespondedReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "not_needed": .notNeeded
            case "not_requested": .notRequested
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .notNeeded: "not_needed"
        case .notRequested: "not_requested"
        case .other(let value): value
        }
    }
}

extension Twilio.Verify.ServiceEntityChallenge.FactorType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "push": .push
            case "totp": .totp
            case "passkeys": .passkeys
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .push: "push"
        case .totp: "totp"
        case .passkeys: "passkeys"
        case .other(let value): value
        }
    }
}

extension Twilio.Verify.ServiceEntityChallenge {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case expired
        case approved
        case denied
        case other(String)
    }
}

extension Twilio.Verify.ServiceEntityChallenge {
    public enum RespondedReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case notNeeded
        case notRequested
        case other(String)
    }
}

extension Twilio.Verify.ServiceEntityChallenge {
    public enum FactorType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case push
        case totp
        case passkeys
        case other(String)
    }
}
