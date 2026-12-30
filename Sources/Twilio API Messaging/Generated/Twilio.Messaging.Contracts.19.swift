public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Twilio_API_Messaging_Types

extension TwilioMessagingContracts.API.V1.LinkShortening.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MessagingServices: MessagingServices.Interface, Sendable {
        public protocol Interface {
            func create(domainSid: String, messagingServiceSid: String) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1LinkshorteningMessagingService
            func delete(domainSid: String, messagingServiceSid: String) async throws(Twilio.Messaging.Failure)
        }
    }
}

extension TwilioMessagingContracts.API.V1.LinkShortening.Domains.MessagingServices: HTTP.Interface {}

extension TwilioMessagingContracts.API.V1.LinkShortening.Domains.MessagingServices.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/LinkShortening/Domains"
        \.domainSid
        "MessagingServices"
        \.messagingServiceSid
    }
}

extension TwilioMessagingContracts.API.V1.LinkShortening.Domains.MessagingServices.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/LinkShortening/Domains"
        \.domainSid
        "MessagingServices"
        \.messagingServiceSid
    }
}
