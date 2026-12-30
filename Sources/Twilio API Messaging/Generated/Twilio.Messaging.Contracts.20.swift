public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
import JSON
public import Twilio_API_Messaging_Types

extension TwilioMessagingContracts.API.V1.LinkShortening {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domains: Domains.Interface, Sendable {
        public protocol Interface {
            var certificate: TwilioMessagingContracts.API.V1.LinkShortening.Domains.Certificate { get }
            var config: TwilioMessagingContracts.API.V1.LinkShortening.Domains.Config { get }
            var validateDns: TwilioMessagingContracts.API.V1.LinkShortening.Domains.ValidateDns { get }
            var messagingServices: TwilioMessagingContracts.API.V1.LinkShortening.Domains.MessagingServices { get }
            func requestManagedCert(domainSid: String) async throws(Twilio.Messaging.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Twilio.Messaging.V1RequestManagedCert>
        }
    }
}

extension TwilioMessagingContracts.API.V1.LinkShortening.Domains: HTTP.Interface {}

extension TwilioMessagingContracts.API.V1.LinkShortening.Domains.RequestManagedCert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/LinkShortening/Domains"
        \.domainSid
        "RequestManagedCert"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Twilio.Messaging.V1RequestManagedCert.Codec>>, Twilio.Messaging.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Twilio.Messaging.V1RequestManagedCert.coder)), or: Twilio.Messaging.Failure.refusal)
    }
}
