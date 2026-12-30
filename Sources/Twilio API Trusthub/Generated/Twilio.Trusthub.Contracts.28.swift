public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioTrusthubContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: TwilioTrusthubContracts.API.V1 { get }
        }
    }
}

extension TwilioTrusthubContracts.API: HTTP.Interface {}
