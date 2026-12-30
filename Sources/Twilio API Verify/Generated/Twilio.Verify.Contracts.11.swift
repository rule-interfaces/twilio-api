public import Coder
import Coder_Macros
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
    public struct VerifyFactor: VerifyFactor.Interface, Sendable {
        public protocol Interface {
            func create(
                serviceSid: String,
                _ request: TwilioVerifyContracts.API.V2.Services.Passkeys.VerifyFactor.Request.Create
            ) async throws(Twilio.Verify.Failure) -> TwilioVerifyContracts.API.V2.Services.Passkeys.VerifyFactor.Reply.Create
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.Passkeys.VerifyFactor: HTTP.Interface {}

extension TwilioVerifyContracts.API.V2.Services.Passkeys.VerifyFactor.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Services"
        \.serviceSid
        "Passkeys/VerifyFactor"
        HTTP.Body.json(TwilioVerifyContracts.API.V2.Services.Passkeys.VerifyFactor.Request.Create.self)
    }
}

extension TwilioVerifyContracts.API.V2.Services.Passkeys.VerifyFactor {
    public enum Request {}
}

extension TwilioVerifyContracts.API.V2.Services.Passkeys.VerifyFactor.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Absent(TwilioVerifyContracts.API.V2.Services.Passkeys.VerifyFactor.Request.Create.TypeValue.publicKey)
        public let type: TwilioVerifyContracts.API.V2.Services.Passkeys.VerifyFactor.Request.Create.TypeValue
        public var response: TwilioVerifyContracts.API.V2.Services.Passkeys.VerifyFactor.Request.Create.Response
        public var id: String?
        @Named("rawId")
        public var rawId: String?
        @Named("authenticatorAttachment")
        public var authenticatorAttachment: TwilioVerifyContracts.API.V2.Services.Passkeys.VerifyFactor.Request.Create.AuthenticatorAttachment?

        public init(
            response: TwilioVerifyContracts.API.V2.Services.Passkeys.VerifyFactor.Request.Create.Response,
            id: String? = nil,
            rawId: String? = nil,
            authenticatorAttachment: TwilioVerifyContracts.API.V2.Services.Passkeys.VerifyFactor.Request.Create.AuthenticatorAttachment? = nil
        ) {
            self.response = response
            self.id = id
            self.rawId = rawId
            self.authenticatorAttachment = authenticatorAttachment
            self.type = .publicKey
        }

        private init(
            type: TwilioVerifyContracts.API.V2.Services.Passkeys.VerifyFactor.Request.Create.TypeValue,
            response: TwilioVerifyContracts.API.V2.Services.Passkeys.VerifyFactor.Request.Create.Response,
            id: String?,
            rawId: String?,
            authenticatorAttachment: TwilioVerifyContracts.API.V2.Services.Passkeys.VerifyFactor.Request.Create.AuthenticatorAttachment?
        ) {
            self.type = type
            self.response = response
            self.id = id
            self.rawId = rawId
            self.authenticatorAttachment = authenticatorAttachment
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.Passkeys.VerifyFactor {
    public enum Reply {}
}

extension TwilioVerifyContracts.API.V2.Services.Passkeys.VerifyFactor.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var serviceSid: String?
        public var entitySid: String?
        public var identity: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var friendlyName: String?
        public var status: TwilioVerifyContracts.API.V2.Services.Passkeys.VerifyFactor.Reply.Create.Status?
        public var factorType: TwilioVerifyContracts.API.V2.Services.Passkeys.VerifyFactor.Reply.Create.FactorType?
        public var config: JSON?
        public var metadata: JSON?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            serviceSid: String? = nil,
            entitySid: String? = nil,
            identity: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            friendlyName: String? = nil,
            status: TwilioVerifyContracts.API.V2.Services.Passkeys.VerifyFactor.Reply.Create.Status? = nil,
            factorType: TwilioVerifyContracts.API.V2.Services.Passkeys.VerifyFactor.Reply.Create.FactorType? = nil,
            config: JSON? = nil,
            metadata: JSON? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.serviceSid = serviceSid
            self.entitySid = entitySid
            self.identity = identity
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

extension TwilioVerifyContracts.API.V2.Services.Passkeys.VerifyFactor.Request.Create.AuthenticatorAttachment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "platform": .platform
            case "cross-platform": .crossPlatform
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .platform: "platform"
        case .crossPlatform: "cross-platform"
        case .other(let value): value
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.Passkeys.VerifyFactor.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension TwilioVerifyContracts.API.V2.Services.Passkeys.VerifyFactor.Request.Create.Response.Transports {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "usb": .usb
            case "nfc": .nfc
            case "ble": .ble
            case "smart-card": .smartCard
            case "internal": .`internal`
            case "hybrid": .hybrid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .usb: "usb"
        case .nfc: "nfc"
        case .ble: "ble"
        case .smartCard: "smart-card"
        case .`internal`: "internal"
        case .hybrid: "hybrid"
        case .other(let value): value
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.Passkeys.VerifyFactor.Request.Create.Response {
    public enum Transports: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case usb
        case nfc
        case ble
        case smartCard
        case `internal`
        case hybrid
        case other(String)
    }
}

extension TwilioVerifyContracts.API.V2.Services.Passkeys.VerifyFactor.Request.Create {
    public enum AuthenticatorAttachment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case platform
        case crossPlatform
        case other(String)
    }
}

extension TwilioVerifyContracts.API.V2.Services.Passkeys.VerifyFactor.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case publicKey = "public-key"
    }
}

extension TwilioVerifyContracts.API.V2.Services.Passkeys.VerifyFactor.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Response: Hashable, Sendable, JSON.Coded {
        @Named("attestationObject")
        public var attestationObject: String?
        @Named("clientDataJSON")
        public var clientDataJson: String?
        public var transports: [TwilioVerifyContracts.API.V2.Services.Passkeys.VerifyFactor.Request.Create.Response.Transports]?

        public init(
            attestationObject: String? = nil,
            clientDataJson: String? = nil,
            transports: [TwilioVerifyContracts.API.V2.Services.Passkeys.VerifyFactor.Request.Create.Response.Transports]? = nil
        ) {
            self.attestationObject = attestationObject
            self.clientDataJson = clientDataJson
            self.transports = transports
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.Passkeys.VerifyFactor.Reply.Create.Status {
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

extension TwilioVerifyContracts.API.V2.Services.Passkeys.VerifyFactor.Reply.Create.FactorType {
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

extension TwilioVerifyContracts.API.V2.Services.Passkeys.VerifyFactor.Reply.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unverified
        case verified
        case other(String)
    }
}

extension TwilioVerifyContracts.API.V2.Services.Passkeys.VerifyFactor.Reply.Create {
    public enum FactorType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case push
        case totp
        case passkeys
        case other(String)
    }
}
