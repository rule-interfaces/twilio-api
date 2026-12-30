public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioVideoContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: TwilioVideoContracts.API.V1 { get }
        }
    }
}

extension TwilioVideoContracts.API: HTTP.Interface {}
