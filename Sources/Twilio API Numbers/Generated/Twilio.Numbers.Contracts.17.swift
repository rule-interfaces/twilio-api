public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio_API_Numbers_Types

extension TwilioNumbersContracts.API.V1.CallerIds {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct VoiceVerifications: VoiceVerifications.Interface, Sendable {
        public protocol Interface {
            func create(_ request: TwilioNumbersContracts.API.V1.CallerIds.VoiceVerifications.Request.Create) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V1VoiceVerification
        }
    }
}

extension TwilioNumbersContracts.API.V1.CallerIds.VoiceVerifications: HTTP.Interface {}

extension TwilioNumbersContracts.API.V1.CallerIds.VoiceVerifications.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/CallerIds/VoiceVerifications"
        HTTP.Body.json(TwilioNumbersContracts.API.V1.CallerIds.VoiceVerifications.Request.Create.self)
    }
}

extension TwilioNumbersContracts.API.V1.CallerIds.VoiceVerifications {
    public enum Request {}
}

extension TwilioNumbersContracts.API.V1.CallerIds.VoiceVerifications.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var phoneNumber: String
        public var friendlyName: String?
        public var customCode: String?
        public var callDelay: String?
        public var statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var statusCallbackMethod: TwilioNumbersContracts.API.V1.CallerIds.VoiceVerifications.Request.Create.StatusCallbackMethod?
        public var `extension`: String?
        public var customSuccessMessage: String?

        public init(
            phoneNumber: String,
            friendlyName: String? = nil,
            customCode: String? = nil,
            callDelay: String? = nil,
            statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            statusCallbackMethod: TwilioNumbersContracts.API.V1.CallerIds.VoiceVerifications.Request.Create.StatusCallbackMethod? = nil,
            extension: String? = nil,
            customSuccessMessage: String? = nil
        ) {
            self.phoneNumber = phoneNumber
            self.friendlyName = friendlyName
            self.customCode = customCode
            self.callDelay = callDelay
            self.statusCallback = statusCallback
            self.statusCallbackMethod = statusCallbackMethod
            self.`extension` = `extension`
            self.customSuccessMessage = customSuccessMessage
        }
    }
}

extension TwilioNumbersContracts.API.V1.CallerIds.VoiceVerifications.Request.Create.StatusCallbackMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HEAD": .head
            case "GET": .get
            case "POST": .post
            case "PATCH": .patch
            case "PUT": .put
            case "DELETE": .delete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .head: "HEAD"
        case .get: "GET"
        case .post: "POST"
        case .patch: "PATCH"
        case .put: "PUT"
        case .delete: "DELETE"
        case .other(let value): value
        }
    }
}

extension TwilioNumbersContracts.API.V1.CallerIds.VoiceVerifications.Request.Create {
    public enum StatusCallbackMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case head
        case get
        case post
        case patch
        case put
        case delete
        case other(String)
    }
}
