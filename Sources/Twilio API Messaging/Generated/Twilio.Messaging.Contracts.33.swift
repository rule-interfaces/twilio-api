public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Twilio_API_Messaging_Types

extension TwilioMessagingContracts.API.V2.LinkShortening.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Certificate: Certificate.Interface, Sendable {
        public protocol Interface {
            func get(domainSid: String) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V2DomainCertV4
        }
    }
}

extension TwilioMessagingContracts.API.V2.LinkShortening.Domains.Certificate: HTTP.Interface {}

extension TwilioMessagingContracts.API.V2.LinkShortening.Domains.Certificate.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/LinkShortening/Domains"
        \.domainSid
        "Certificate"
    }
}
