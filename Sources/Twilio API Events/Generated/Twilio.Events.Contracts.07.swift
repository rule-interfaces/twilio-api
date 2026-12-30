public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioEventsContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var types: TwilioEventsContracts.API.V1.Types { get }
            var schemas: TwilioEventsContracts.API.V1.Schemas { get }
            var sinks: TwilioEventsContracts.API.V1.Sinks { get }
            var subscriptions: TwilioEventsContracts.API.V1.Subscriptions { get }
        }
    }
}

extension TwilioEventsContracts.API.V1: HTTP.Interface {}
