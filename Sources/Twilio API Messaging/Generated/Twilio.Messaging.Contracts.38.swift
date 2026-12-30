public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioMessagingContracts.API.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Indicators: Indicators.Interface, Sendable {
        public protocol Interface {
            var typing: TwilioMessagingContracts.API.V3.Indicators.Typing { get }
        }
    }
}

extension TwilioMessagingContracts.API.V3.Indicators: HTTP.Interface {}
