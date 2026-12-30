public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioMessagingContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Indicators: Indicators.Interface, Sendable {
        public protocol Interface {
            var typing: TwilioMessagingContracts.API.V2.Indicators.Typing { get }
        }
    }
}

extension TwilioMessagingContracts.API.V2.Indicators: HTTP.Interface {}
