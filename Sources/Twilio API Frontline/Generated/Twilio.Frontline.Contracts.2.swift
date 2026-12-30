public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioFrontlineContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var users: TwilioFrontlineContracts.API.V1.Users { get }
        }
    }
}

extension TwilioFrontlineContracts.API.V1: HTTP.Interface {}
