public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Twilio_API_Numbers_Types

extension TwilioNumbersContracts.API.V1.HostedNumber.Eligibility {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            func create(_ request: JSON) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V1BulkEligibility
            func get(requestId: String) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V1BulkEligibility
        }
    }
}

extension TwilioNumbersContracts.API.V1.HostedNumber.Eligibility.Bulk: HTTP.Interface {}

extension TwilioNumbersContracts.API.V1.HostedNumber.Eligibility.Bulk.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/HostedNumber/Eligibility/Bulk"
        HTTP.Body.json(JSON.self)
    }
}

extension TwilioNumbersContracts.API.V1.HostedNumber.Eligibility.Bulk.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/HostedNumber/Eligibility/Bulk"
        \.requestId
    }
}
