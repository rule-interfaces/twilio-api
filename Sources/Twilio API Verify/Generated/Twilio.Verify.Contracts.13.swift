public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio_API_Verify_Types

extension TwilioVerifyContracts.API.V2.Services.Passkeys {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Challenges: Challenges.Interface, Sendable {
        public protocol Interface {
            func create(
                serviceSid: String,
                _ request: TwilioVerifyContracts.API.V2.Services.Passkeys.Challenges.Request.Create
            ) async throws(Twilio.Verify.Failure) -> TwilioVerifyContracts.API.V2.Services.Passkeys.Challenges.Reply.Create
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.Passkeys.Challenges: HTTP.Interface {}

extension TwilioVerifyContracts.API.V2.Services.Passkeys.Challenges.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Services"
        \.serviceSid
        "Passkeys/Challenges"
        HTTP.Body.json(TwilioVerifyContracts.API.V2.Services.Passkeys.Challenges.Request.Create.self)
    }
}

extension TwilioVerifyContracts.API.V2.Services.Passkeys.Challenges {
    public enum Request {}
}

extension TwilioVerifyContracts.API.V2.Services.Passkeys.Challenges.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var identity: String?
        public var factorSid: String?

        public init(identity: String? = nil, factorSid: String? = nil) {
            self.identity = identity
            self.factorSid = factorSid
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.Passkeys.Challenges {
    public enum Reply {}
}

extension TwilioVerifyContracts.API.V2.Services.Passkeys.Challenges.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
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
        public var status: TwilioVerifyContracts.API.V2.Services.Passkeys.Challenges.Reply.Create.Status?
        public var respondedReason: TwilioVerifyContracts.API.V2.Services.Passkeys.Challenges.Reply.Create.RespondedReason?
        public var details: JSON?
        public var hiddenDetails: JSON?
        public var metadata: JSON?
        public var factorType: TwilioVerifyContracts.API.V2.Services.Passkeys.Challenges.Reply.Create.FactorType?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?
        public var options: JSON?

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
            status: TwilioVerifyContracts.API.V2.Services.Passkeys.Challenges.Reply.Create.Status? = nil,
            respondedReason: TwilioVerifyContracts.API.V2.Services.Passkeys.Challenges.Reply.Create.RespondedReason? = nil,
            details: JSON? = nil,
            hiddenDetails: JSON? = nil,
            metadata: JSON? = nil,
            factorType: TwilioVerifyContracts.API.V2.Services.Passkeys.Challenges.Reply.Create.FactorType? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil,
            options: JSON? = nil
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
            self.options = options
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.Passkeys.Challenges.Reply.Create.Status {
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

extension TwilioVerifyContracts.API.V2.Services.Passkeys.Challenges.Reply.Create.RespondedReason {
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

extension TwilioVerifyContracts.API.V2.Services.Passkeys.Challenges.Reply.Create.FactorType {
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

extension TwilioVerifyContracts.API.V2.Services.Passkeys.Challenges.Reply.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case expired
        case approved
        case denied
        case other(String)
    }
}

extension TwilioVerifyContracts.API.V2.Services.Passkeys.Challenges.Reply.Create {
    public enum RespondedReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case notNeeded
        case notRequested
        case other(String)
    }
}

extension TwilioVerifyContracts.API.V2.Services.Passkeys.Challenges.Reply.Create {
    public enum FactorType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case push
        case totp
        case passkeys
        case other(String)
    }
}
