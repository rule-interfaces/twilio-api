public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Twilio_API_Messaging_Types

extension TwilioMessagingContracts.API.V1.LinkShortening.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ValidateDns: ValidateDns.Interface, Sendable {
        public protocol Interface {
            func get(domainSid: String) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1DomainDnsValidation
        }
    }
}

extension TwilioMessagingContracts.API.V1.LinkShortening.Domains.ValidateDns: HTTP.Interface {}

extension TwilioMessagingContracts.API.V1.LinkShortening.Domains.ValidateDns.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/LinkShortening/Domains"
        \.domainSid
        "ValidateDns"
    }
}
