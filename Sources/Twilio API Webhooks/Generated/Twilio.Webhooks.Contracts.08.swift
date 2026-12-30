public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioWebhooksContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            var sharedKeys: TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys { get }
            var authProfiles: TwilioWebhooksContracts.API.V1.Webhooks.AuthProfiles { get }
            var settings: TwilioWebhooksContracts.API.V1.Webhooks.Settings { get }
            var rules: TwilioWebhooksContracts.API.V1.Webhooks.Rules { get }
            var operations: TwilioWebhooksContracts.API.V1.Webhooks.Operations { get }
            var tests: TwilioWebhooksContracts.API.V1.Webhooks.Tests { get }
            var edgeZones: TwilioWebhooksContracts.API.V1.Webhooks.EdgeZones { get }
        }
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks: HTTP.Interface {}
