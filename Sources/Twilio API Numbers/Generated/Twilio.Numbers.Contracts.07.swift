import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Twilio_API_Numbers_Types

extension TwilioNumbersContracts.API.V1.Porting.Portability {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PhoneNumber: PhoneNumber.Interface, Sendable {
        public protocol Interface {
            func get(
                phoneNumber: String,
                _ query: TwilioNumbersContracts.API.V1.Porting.Portability.PhoneNumber.Request.GetQuery
            ) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V1PortingPortability
        }
    }
}

extension TwilioNumbersContracts.API.V1.Porting.Portability.PhoneNumber: HTTP.Interface {}

extension TwilioNumbersContracts.API.V1.Porting.Portability.PhoneNumber.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Porting/Portability/PhoneNumber"
        \.phoneNumber
        HTTP.Query.form(TwilioNumbersContracts.API.V1.Porting.Portability.PhoneNumber.Request.GetQuery.self)
    }
}

extension TwilioNumbersContracts.API.V1.Porting.Portability.PhoneNumber {
    public enum Request {}
}

extension TwilioNumbersContracts.API.V1.Porting.Portability.PhoneNumber.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("TargetAccountSid")
        public var targetAccountSid: String?
        @Named("AddressSid")
        public var addressSid: String?

        public init(targetAccountSid: String? = nil, addressSid: String? = nil) {
            self.targetAccountSid = targetAccountSid
            self.addressSid = addressSid
        }
    }
}
