public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioVerifyContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v2: TwilioVerifyContracts.API.V2 { get }
        }
    }
}

extension TwilioVerifyContracts.API: HTTP.Interface {}
