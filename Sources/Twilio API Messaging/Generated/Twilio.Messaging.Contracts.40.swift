public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioMessagingContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V3: V3.Interface, Sendable {
        public protocol Interface {
            var indicators: TwilioMessagingContracts.API.V3.Indicators { get }
            var messageCostEstimate: TwilioMessagingContracts.API.V3.MessageCostEstimate { get }
        }
    }
}

extension TwilioMessagingContracts.API.V3: HTTP.Interface {}
