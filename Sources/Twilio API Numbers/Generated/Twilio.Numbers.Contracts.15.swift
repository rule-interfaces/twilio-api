public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_API_Numbers_Types

extension TwilioNumbersContracts.API.V1.CallerIds {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SmsVerifications: SmsVerifications.Interface, Sendable {
        public protocol Interface {
            func create(_ request: TwilioNumbersContracts.API.V1.CallerIds.SmsVerifications.Request.Create) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V1SmsVerification
        }
    }
}

extension TwilioNumbersContracts.API.V1.CallerIds.SmsVerifications: HTTP.Interface {}

extension TwilioNumbersContracts.API.V1.CallerIds.SmsVerifications.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/CallerIds/SmsVerifications"
        HTTP.Body.json(TwilioNumbersContracts.API.V1.CallerIds.SmsVerifications.Request.Create.self)
    }
}

extension TwilioNumbersContracts.API.V1.CallerIds.SmsVerifications {
    public enum Request {}
}

extension TwilioNumbersContracts.API.V1.CallerIds.SmsVerifications.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var to: String
        public var locale: String?
        public var friendlyName: String?

        public init(to: String, locale: String? = nil, friendlyName: String? = nil) {
            self.to = to
            self.locale = locale
            self.friendlyName = friendlyName
        }
    }
}
