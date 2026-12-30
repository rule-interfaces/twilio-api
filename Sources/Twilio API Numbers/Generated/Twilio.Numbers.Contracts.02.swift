public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Twilio_API_Numbers_Types

extension TwilioNumbersContracts.API.V1.HostedNumber {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Eligibility: Eligibility.Interface, Sendable {
        public protocol Interface {
            var bulk: TwilioNumbersContracts.API.V1.HostedNumber.Eligibility.Bulk { get }
            func create(_ request: JSON) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V1Eligibility
        }
    }
}

extension TwilioNumbersContracts.API.V1.HostedNumber.Eligibility: HTTP.Interface {}

extension TwilioNumbersContracts.API.V1.HostedNumber.Eligibility.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/HostedNumber/Eligibility"
        HTTP.Body.json(JSON.self)
    }
}
