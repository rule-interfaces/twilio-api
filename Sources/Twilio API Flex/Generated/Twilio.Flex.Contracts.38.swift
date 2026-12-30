public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioFlexContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: TwilioFlexContracts.API.V1 { get }
            var v2: TwilioFlexContracts.API.V2 { get }
        }
    }
}

extension TwilioFlexContracts.API: HTTP.Interface {}
