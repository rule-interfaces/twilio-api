public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioStudioContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var flows: TwilioStudioContracts.API.V2.Flows { get }
        }
    }
}

extension TwilioStudioContracts.API.V2: HTTP.Interface {}
