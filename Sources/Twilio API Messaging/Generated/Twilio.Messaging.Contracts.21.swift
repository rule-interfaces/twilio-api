public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Twilio_API_Messaging_Types

extension TwilioMessagingContracts.API.V1.LinkShortening.MessagingService {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DomainConfig: DomainConfig.Interface, Sendable {
        public protocol Interface {
            func get(messagingServiceSid: String) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1DomainConfigMessagingService
        }
    }
}

extension TwilioMessagingContracts.API.V1.LinkShortening.MessagingService.DomainConfig: HTTP.Interface {}

extension TwilioMessagingContracts.API.V1.LinkShortening.MessagingService.DomainConfig.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/LinkShortening/MessagingService"
        \.messagingServiceSid
        "DomainConfig"
    }
}
