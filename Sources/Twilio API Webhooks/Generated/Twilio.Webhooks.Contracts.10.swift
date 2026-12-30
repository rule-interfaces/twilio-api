public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioWebhooksContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: TwilioWebhooksContracts.API.V1 { get }
        }
    }
}

extension TwilioWebhooksContracts.API: HTTP.Interface {}
