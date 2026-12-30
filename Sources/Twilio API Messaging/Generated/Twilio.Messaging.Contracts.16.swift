import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
import JSON
public import Twilio_API_Messaging_Types

extension TwilioMessagingContracts.API.V1.LinkShortening.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Certificate: Certificate.Interface, Sendable {
        public protocol Interface {
            func get(domainSid: String) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1DomainCertV4
            func update(
                domainSid: String,
                _ request: TwilioMessagingContracts.API.V1.LinkShortening.Domains.Certificate.Request.Update
            ) async throws(Twilio.Messaging.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Twilio.Messaging.V1DomainCertV4>
            func delete(domainSid: String) async throws(Twilio.Messaging.Failure)
        }
    }
}

extension TwilioMessagingContracts.API.V1.LinkShortening.Domains.Certificate: HTTP.Interface {}

extension TwilioMessagingContracts.API.V1.LinkShortening.Domains.Certificate.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/LinkShortening/Domains"
        \.domainSid
        "Certificate"
    }
}

extension TwilioMessagingContracts.API.V1.LinkShortening.Domains.Certificate.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/LinkShortening/Domains"
        \.domainSid
        "Certificate"
        HTTP.Body.form(TwilioMessagingContracts.API.V1.LinkShortening.Domains.Certificate.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Twilio.Messaging.V1DomainCertV4.Codec>>, Twilio.Messaging.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Twilio.Messaging.V1DomainCertV4.coder)), or: Twilio.Messaging.Failure.refusal)
    }
}

extension TwilioMessagingContracts.API.V1.LinkShortening.Domains.Certificate.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/LinkShortening/Domains"
        \.domainSid
        "Certificate"
    }
}

extension TwilioMessagingContracts.API.V1.LinkShortening.Domains.Certificate {
    public enum Request {}
}

extension TwilioMessagingContracts.API.V1.LinkShortening.Domains.Certificate.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("TlsCert")
        public var tlsCert: String

        public init(tlsCert: String) {
            self.tlsCert = tlsCert
        }
    }
}
