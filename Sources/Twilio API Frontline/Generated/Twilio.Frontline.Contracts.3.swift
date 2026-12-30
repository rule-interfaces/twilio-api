public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioFrontlineContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: TwilioFrontlineContracts.API.V1 { get }
        }
    }
}

extension TwilioFrontlineContracts.API: HTTP.Interface {}
