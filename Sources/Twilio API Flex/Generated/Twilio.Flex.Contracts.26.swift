public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Twilio_API_Flex_Types

extension TwilioFlexContracts.API.V1.Interactions.Channels {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transfers: Transfers.Interface, Sendable {
        public protocol Interface {
            func create(interactionSid: String, channelSid: String, _ request: JSON) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1InteractionChannelInteractionTransfer
            func get(interactionSid: String, channelSid: String, sid: String) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1InteractionChannelInteractionTransfer
            func update(interactionSid: String, channelSid: String, sid: String, _ request: JSON) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1InteractionChannelInteractionTransfer
        }
    }
}

extension TwilioFlexContracts.API.V1.Interactions.Channels.Transfers: HTTP.Interface {}

extension TwilioFlexContracts.API.V1.Interactions.Channels.Transfers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Interactions"
        \.interactionSid
        "Channels"
        \.channelSid
        "Transfers"
        HTTP.Body.json(JSON.self)
    }
}

extension TwilioFlexContracts.API.V1.Interactions.Channels.Transfers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Interactions"
        \.interactionSid
        "Channels"
        \.channelSid
        "Transfers"
        \.sid
    }
}

extension TwilioFlexContracts.API.V1.Interactions.Channels.Transfers.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Interactions"
        \.interactionSid
        "Channels"
        \.channelSid
        "Transfers"
        \.sid
        HTTP.Body.json(JSON.self)
    }
}
