public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioStudioContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var flows: TwilioStudioContracts.API.V1.Flows { get }
        }
    }
}

extension TwilioStudioContracts.API.V1: HTTP.Interface {}
