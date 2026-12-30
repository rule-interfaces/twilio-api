public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioMessagingContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: TwilioMessagingContracts.API.V1 { get }
            var v2: TwilioMessagingContracts.API.V2 { get }
            var v3: TwilioMessagingContracts.API.V3 { get }
        }
    }
}

extension TwilioMessagingContracts.API: HTTP.Interface {}
