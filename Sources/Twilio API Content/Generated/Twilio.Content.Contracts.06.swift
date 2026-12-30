public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioContentContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var content: TwilioContentContracts.API.V1.Content { get }
            var contentAndApprovals: TwilioContentContracts.API.V1.ContentAndApprovals { get }
            var legacyContent: TwilioContentContracts.API.V1.LegacyContent { get }
        }
    }
}

extension TwilioContentContracts.API.V1: HTTP.Interface {}
