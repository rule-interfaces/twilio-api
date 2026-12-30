public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioMessagingContracts.API.V1.Services {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Compliance: Compliance.Interface, Sendable {
        public protocol Interface {
            var usa2p: TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p { get }
        }
    }
}

extension TwilioMessagingContracts.API.V1.Services.Compliance: HTTP.Interface {}
