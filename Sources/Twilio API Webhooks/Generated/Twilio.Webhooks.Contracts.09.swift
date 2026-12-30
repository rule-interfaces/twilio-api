public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioWebhooksContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var webhooks: TwilioWebhooksContracts.API.V1.Webhooks { get }
        }
    }
}

extension TwilioWebhooksContracts.API.V1: HTTP.Interface {}
