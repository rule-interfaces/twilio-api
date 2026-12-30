public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_API_Lookups_Types

extension TwilioLookupsContracts.API.V2.PhoneNumbers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Overrides: Overrides.Interface, Sendable {
        public protocol Interface {
            func get(phoneNumber: String, field: String) async throws(Twilio.Lookups.Failure) -> Twilio.Lookups.OverridesResponse
            func create(
                phoneNumber: String,
                field: String,
                _ request: TwilioLookupsContracts.API.V2.PhoneNumbers.Overrides.Request.Create
            ) async throws(Twilio.Lookups.Failure) -> Twilio.Lookups.OverridesResponse
            func update(
                phoneNumber: String,
                field: String,
                _ request: TwilioLookupsContracts.API.V2.PhoneNumbers.Overrides.Request.Update
            ) async throws(Twilio.Lookups.Failure) -> Twilio.Lookups.OverridesResponse
            func delete(phoneNumber: String, field: String) async throws(Twilio.Lookups.Failure)
        }
    }
}

extension TwilioLookupsContracts.API.V2.PhoneNumbers.Overrides: HTTP.Interface {}

extension TwilioLookupsContracts.API.V2.PhoneNumbers.Overrides.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/PhoneNumbers"
        \.phoneNumber
        "Overrides"
        \.field
    }
}

extension TwilioLookupsContracts.API.V2.PhoneNumbers.Overrides.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/PhoneNumbers"
        \.phoneNumber
        "Overrides"
        \.field
        HTTP.Body.json(TwilioLookupsContracts.API.V2.PhoneNumbers.Overrides.Request.Create.self)
    }
}

extension TwilioLookupsContracts.API.V2.PhoneNumbers.Overrides.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/PhoneNumbers"
        \.phoneNumber
        "Overrides"
        \.field
        HTTP.Body.json(TwilioLookupsContracts.API.V2.PhoneNumbers.Overrides.Request.Update.self)
    }
}

extension TwilioLookupsContracts.API.V2.PhoneNumbers.Overrides.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/PhoneNumbers"
        \.phoneNumber
        "Overrides"
        \.field
    }
}

extension TwilioLookupsContracts.API.V2.PhoneNumbers.Overrides {
    public enum Request {}
}

extension TwilioLookupsContracts.API.V2.PhoneNumbers.Overrides.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var lineType: TwilioLookupsContracts.API.V2.PhoneNumbers.Overrides.Request.Create.LineType?
        public var reason: String?

        public init(lineType: TwilioLookupsContracts.API.V2.PhoneNumbers.Overrides.Request.Create.LineType? = nil, reason: String? = nil) {
            self.lineType = lineType
            self.reason = reason
        }
    }
}

extension TwilioLookupsContracts.API.V2.PhoneNumbers.Overrides.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var lineType: TwilioLookupsContracts.API.V2.PhoneNumbers.Overrides.Request.Update.LineType?
        public var reason: String?

        public init(lineType: TwilioLookupsContracts.API.V2.PhoneNumbers.Overrides.Request.Update.LineType? = nil, reason: String? = nil) {
            self.lineType = lineType
            self.reason = reason
        }
    }
}

extension TwilioLookupsContracts.API.V2.PhoneNumbers.Overrides.Request.Create.LineType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mobile": .mobile
            case "landline": .landline
            case "tollFree": .tollFree
            case "fixedVoip": .fixedVoip
            case "nonFixedVoip": .nonFixedVoip
            case "personal": .personal
            case "premium": .premium
            case "voicemail": .voicemail
            case "sharedCost": .sharedCost
            case "uan": .uan
            case "pager": .pager
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mobile: "mobile"
        case .landline: "landline"
        case .tollFree: "tollFree"
        case .fixedVoip: "fixedVoip"
        case .nonFixedVoip: "nonFixedVoip"
        case .personal: "personal"
        case .premium: "premium"
        case .voicemail: "voicemail"
        case .sharedCost: "sharedCost"
        case .uan: "uan"
        case .pager: "pager"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension TwilioLookupsContracts.API.V2.PhoneNumbers.Overrides.Request.Create {
    public enum LineType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mobile
        case landline
        case tollFree
        case fixedVoip
        case nonFixedVoip
        case personal
        case premium
        case voicemail
        case sharedCost
        case uan
        case pager
        case unknown
        case other(String)
    }
}

extension TwilioLookupsContracts.API.V2.PhoneNumbers.Overrides.Request.Update.LineType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mobile": .mobile
            case "landline": .landline
            case "tollFree": .tollFree
            case "fixedVoip": .fixedVoip
            case "nonFixedVoip": .nonFixedVoip
            case "personal": .personal
            case "premium": .premium
            case "voicemail": .voicemail
            case "sharedCost": .sharedCost
            case "uan": .uan
            case "pager": .pager
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mobile: "mobile"
        case .landline: "landline"
        case .tollFree: "tollFree"
        case .fixedVoip: "fixedVoip"
        case .nonFixedVoip: "nonFixedVoip"
        case .personal: "personal"
        case .premium: "premium"
        case .voicemail: "voicemail"
        case .sharedCost: "sharedCost"
        case .uan: "uan"
        case .pager: "pager"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension TwilioLookupsContracts.API.V2.PhoneNumbers.Overrides.Request.Update {
    public enum LineType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mobile
        case landline
        case tollFree
        case fixedVoip
        case nonFixedVoip
        case personal
        case premium
        case voicemail
        case sharedCost
        case uan
        case pager
        case unknown
        case other(String)
    }
}
