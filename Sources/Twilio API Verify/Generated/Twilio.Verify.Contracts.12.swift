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
    public struct Factors: Factors.Interface, Sendable {
        public protocol Interface {
            func create(
                serviceSid: String,
                _ request: TwilioVerifyContracts.API.V2.Services.Passkeys.Factors.Request.Create
            ) async throws(Twilio.Verify.Failure) -> TwilioVerifyContracts.API.V2.Services.Passkeys.Factors.Reply.Create
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.Passkeys.Factors: HTTP.Interface {}

extension TwilioVerifyContracts.API.V2.Services.Passkeys.Factors.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Services"
        \.serviceSid
        "Passkeys/Factors"
        HTTP.Body.json(TwilioVerifyContracts.API.V2.Services.Passkeys.Factors.Request.Create.self)
    }
}

extension TwilioVerifyContracts.API.V2.Services.Passkeys.Factors {
    public enum Request {}
}

extension TwilioVerifyContracts.API.V2.Services.Passkeys.Factors.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var friendlyName: String
        public var identity: String
        public var config: TwilioVerifyContracts.API.V2.Services.Passkeys.Factors.Request.Create.Config?

        public init(friendlyName: String, identity: String, config: TwilioVerifyContracts.API.V2.Services.Passkeys.Factors.Request.Create.Config? = nil) {
            self.friendlyName = friendlyName
            self.identity = identity
            self.config = config
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.Passkeys.Factors {
    public enum Reply {}
}

extension TwilioVerifyContracts.API.V2.Services.Passkeys.Factors.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var serviceSid: String?
        public var entitySid: String?
        public var identity: String?
        public var binding: JSON?
        public var options: JSON?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var friendlyName: String?
        public var status: TwilioVerifyContracts.API.V2.Services.Passkeys.Factors.Reply.Create.Status?
        public var factorType: TwilioVerifyContracts.API.V2.Services.Passkeys.Factors.Reply.Create.FactorType?
        public var config: JSON?
        public var metadata: JSON?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            serviceSid: String? = nil,
            entitySid: String? = nil,
            identity: String? = nil,
            binding: JSON? = nil,
            options: JSON? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            friendlyName: String? = nil,
            status: TwilioVerifyContracts.API.V2.Services.Passkeys.Factors.Reply.Create.Status? = nil,
            factorType: TwilioVerifyContracts.API.V2.Services.Passkeys.Factors.Reply.Create.FactorType? = nil,
            config: JSON? = nil,
            metadata: JSON? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.serviceSid = serviceSid
            self.entitySid = entitySid
            self.identity = identity
            self.binding = binding
            self.options = options
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.friendlyName = friendlyName
            self.status = status
            self.factorType = factorType
            self.config = config
            self.metadata = metadata
            self.url = url
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.Passkeys.Factors.Request.Create.Config.AuthenticatorAttachment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "platform": .platform
            case "cross-platform": .crossPlatform
            case "any": .any
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .platform: "platform"
        case .crossPlatform: "cross-platform"
        case .any: "any"
        case .other(let value): value
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.Passkeys.Factors.Request.Create.Config.DiscoverableCredentials {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "required": .required
            case "preferred": .preferred
            case "discouraged": .discouraged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .required: "required"
        case .preferred: "preferred"
        case .discouraged: "discouraged"
        case .other(let value): value
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.Passkeys.Factors.Request.Create.Config.UserVerification {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "required": .required
            case "preferred": .preferred
            case "discouraged": .discouraged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .required: "required"
        case .preferred: "preferred"
        case .discouraged: "discouraged"
        case .other(let value): value
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.Passkeys.Factors.Request.Create.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelyingParty: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var origins: [String]?

        public init(id: String? = nil, name: String? = nil, origins: [String]? = nil) {
            self.id = id
            self.name = name
            self.origins = origins
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.Passkeys.Factors.Request.Create.Config {
    public enum AuthenticatorAttachment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case platform
        case crossPlatform
        case any
        case other(String)
    }
}

extension TwilioVerifyContracts.API.V2.Services.Passkeys.Factors.Request.Create.Config {
    public enum DiscoverableCredentials: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case required
        case preferred
        case discouraged
        case other(String)
    }
}

extension TwilioVerifyContracts.API.V2.Services.Passkeys.Factors.Request.Create.Config {
    public enum UserVerification: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case required
        case preferred
        case discouraged
        case other(String)
    }
}

extension TwilioVerifyContracts.API.V2.Services.Passkeys.Factors.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var relyingParty: TwilioVerifyContracts.API.V2.Services.Passkeys.Factors.Request.Create.Config.RelyingParty?
        public var authenticatorAttachment: TwilioVerifyContracts.API.V2.Services.Passkeys.Factors.Request.Create.Config.AuthenticatorAttachment?
        public var discoverableCredentials: TwilioVerifyContracts.API.V2.Services.Passkeys.Factors.Request.Create.Config.DiscoverableCredentials?
        public var userVerification: TwilioVerifyContracts.API.V2.Services.Passkeys.Factors.Request.Create.Config.UserVerification?

        public init(
            relyingParty: TwilioVerifyContracts.API.V2.Services.Passkeys.Factors.Request.Create.Config.RelyingParty? = nil,
            authenticatorAttachment: TwilioVerifyContracts.API.V2.Services.Passkeys.Factors.Request.Create.Config.AuthenticatorAttachment? = nil,
            discoverableCredentials: TwilioVerifyContracts.API.V2.Services.Passkeys.Factors.Request.Create.Config.DiscoverableCredentials? = nil,
            userVerification: TwilioVerifyContracts.API.V2.Services.Passkeys.Factors.Request.Create.Config.UserVerification? = nil
        ) {
            self.relyingParty = relyingParty
            self.authenticatorAttachment = authenticatorAttachment
            self.discoverableCredentials = discoverableCredentials
            self.userVerification = userVerification
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.Passkeys.Factors.Reply.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unverified": .unverified
            case "verified": .verified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unverified: "unverified"
        case .verified: "verified"
        case .other(let value): value
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.Passkeys.Factors.Reply.Create.FactorType {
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

extension TwilioVerifyContracts.API.V2.Services.Passkeys.Factors.Reply.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unverified
        case verified
        case other(String)
    }
}

extension TwilioVerifyContracts.API.V2.Services.Passkeys.Factors.Reply.Create {
    public enum FactorType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case push
        case totp
        case passkeys
        case other(String)
    }
}
