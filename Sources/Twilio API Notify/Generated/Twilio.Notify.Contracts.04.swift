public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioNotifyContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var services: TwilioNotifyContracts.API.V1.Services { get }
            var credentials: TwilioNotifyContracts.API.V1.Credentials { get }
        }
    }
}

extension TwilioNotifyContracts.API.V1: HTTP.Interface {}
