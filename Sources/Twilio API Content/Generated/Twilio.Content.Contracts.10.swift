public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioContentContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: TwilioContentContracts.API.V1 { get }
            var v2: TwilioContentContracts.API.V2 { get }
        }
    }
}

extension TwilioContentContracts.API: HTTP.Interface {}
