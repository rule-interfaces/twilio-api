public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioStudioContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: TwilioStudioContracts.API.V1 { get }
            var v2: TwilioStudioContracts.API.V2 { get }
        }
    }
}

extension TwilioStudioContracts.API: HTTP.Interface {}
