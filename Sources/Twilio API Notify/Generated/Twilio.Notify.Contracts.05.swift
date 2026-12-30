public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioNotifyContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: TwilioNotifyContracts.API.V1 { get }
        }
    }
}

extension TwilioNotifyContracts.API: HTTP.Interface {}
