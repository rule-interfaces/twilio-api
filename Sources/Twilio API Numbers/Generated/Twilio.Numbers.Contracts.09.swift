public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Twilio_API_Numbers_Types

extension TwilioNumbersContracts.API.V1.Porting.Configuration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhook: Webhook.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V1PortingWebhookConfigurationFetch
            func create(_ request: JSON) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V1PortingWebhookConfiguration
            func delete(webhookType: String) async throws(Twilio.Numbers.Failure)
        }
    }
}

extension TwilioNumbersContracts.API.V1.Porting.Configuration.Webhook: HTTP.Interface {}

extension TwilioNumbersContracts.API.V1.Porting.Configuration.Webhook.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Porting/Configuration/Webhook"
    }
}

extension TwilioNumbersContracts.API.V1.Porting.Configuration.Webhook.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Porting/Configuration/Webhook"
        HTTP.Body.json(JSON.self)
    }
}

extension TwilioNumbersContracts.API.V1.Porting.Configuration.Webhook.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Porting/Configuration/Webhook"
        \.webhookType
    }
}
