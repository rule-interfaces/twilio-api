public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioContentContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var content: TwilioContentContracts.API.V2.Content { get }
            var contentAndApprovals: TwilioContentContracts.API.V2.ContentAndApprovals { get }
        }
    }
}

extension TwilioContentContracts.API.V2: HTTP.Interface {}
