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
    public struct SmsVerificationChecks: SmsVerificationChecks.Interface, Sendable {
        public protocol Interface {
            func create(_ request: TwilioNumbersContracts.API.V1.CallerIds.SmsVerificationChecks.Request.Create) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V1SmsVerificationCheck
        }
    }
}

extension TwilioNumbersContracts.API.V1.CallerIds.SmsVerificationChecks: HTTP.Interface {}

extension TwilioNumbersContracts.API.V1.CallerIds.SmsVerificationChecks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/CallerIds/SmsVerificationChecks"
        HTTP.Body.json(TwilioNumbersContracts.API.V1.CallerIds.SmsVerificationChecks.Request.Create.self)
    }
}

extension TwilioNumbersContracts.API.V1.CallerIds.SmsVerificationChecks {
    public enum Request {}
}

extension TwilioNumbersContracts.API.V1.CallerIds.SmsVerificationChecks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var to: String
        public var verificationCode: String
        public var friendlyName: String?

        public init(to: String, verificationCode: String, friendlyName: String? = nil) {
            self.to = to
            self.verificationCode = verificationCode
            self.friendlyName = friendlyName
        }
    }
}
