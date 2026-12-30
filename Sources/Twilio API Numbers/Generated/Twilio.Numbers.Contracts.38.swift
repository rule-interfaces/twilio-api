public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioNumbersContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: TwilioNumbersContracts.API.V1 { get }
            var v2: TwilioNumbersContracts.API.V2 { get }
        }
    }
}

extension TwilioNumbersContracts.API: HTTP.Interface {}
