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
public import Twilio_API_Flex_Types

extension TwilioFlexContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Interactions: Interactions.Interface, Sendable {
        public protocol Interface {
            var channels: TwilioFlexContracts.API.V1.Interactions.Channels { get }
            func create(_ request: TwilioFlexContracts.API.V1.Interactions.Request.Create) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1Interaction
            func get(interactionSid: String) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1Interaction
            func update(interactionSid: String, _ request: TwilioFlexContracts.API.V1.Interactions.Request.Update) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1Interaction
        }
    }
}

extension TwilioFlexContracts.API.V1.Interactions: HTTP.Interface {}

extension TwilioFlexContracts.API.V1.Interactions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Interactions"
        HTTP.Body.form(TwilioFlexContracts.API.V1.Interactions.Request.Create.self)
    }
}

extension TwilioFlexContracts.API.V1.Interactions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Interactions"
        \.interactionSid
    }
}

extension TwilioFlexContracts.API.V1.Interactions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Interactions"
        \.interactionSid
        HTTP.Body.form(TwilioFlexContracts.API.V1.Interactions.Request.Update.self)
    }
}

extension TwilioFlexContracts.API.V1.Interactions {
    public enum Request {}
}

extension TwilioFlexContracts.API.V1.Interactions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("Channel")
        public var channel: [String: String]
        @Named("Routing")
        public var routing: [String: String]?
        @Named("InteractionContextSid")
        public var interactionContextSid: String?
        @Named("WebhookTtid")
        public var webhookTtid: String?

        public init(channel: [String: String], routing: [String: String]? = nil, interactionContextSid: String? = nil, webhookTtid: String? = nil) {
            self.channel = channel
            self.routing = routing
            self.interactionContextSid = interactionContextSid
            self.webhookTtid = webhookTtid
        }
    }
}

extension TwilioFlexContracts.API.V1.Interactions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("WebhookTtid")
        public var webhookTtid: String?

        public init(webhookTtid: String? = nil) {
            self.webhookTtid = webhookTtid
        }
    }
}
