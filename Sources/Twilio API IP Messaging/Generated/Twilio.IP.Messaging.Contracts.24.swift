public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioIPMessagingContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: TwilioIPMessagingContracts.API.V1 { get }
            var v2: TwilioIPMessagingContracts.API.V2 { get }
        }
    }
}

extension TwilioIPMessagingContracts.API: HTTP.Interface {}
