public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Twilio_API_Numbers_Types

extension TwilioNumbersContracts.API.V1.Porting.PortIn {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PhoneNumber: PhoneNumber.Interface, Sendable {
        public protocol Interface {
            func get(portInRequestSid: String, phoneNumberSid: String) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V1PortingPortInPhoneNumber
            func delete(portInRequestSid: String, phoneNumberSid: String) async throws(Twilio.Numbers.Failure)
        }
    }
}

extension TwilioNumbersContracts.API.V1.Porting.PortIn.PhoneNumber: HTTP.Interface {}

extension TwilioNumbersContracts.API.V1.Porting.PortIn.PhoneNumber.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Porting/PortIn"
        \.portInRequestSid
        "PhoneNumber"
        \.phoneNumberSid
    }
}

extension TwilioNumbersContracts.API.V1.Porting.PortIn.PhoneNumber.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Porting/PortIn"
        \.portInRequestSid
        "PhoneNumber"
        \.phoneNumberSid
    }
}
