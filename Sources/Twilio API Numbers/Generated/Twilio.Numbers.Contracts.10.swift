public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioNumbersContracts.API.V1.Porting {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configuration: Configuration.Interface, Sendable {
        public protocol Interface {
            var webhook: TwilioNumbersContracts.API.V1.Porting.Configuration.Webhook { get }
        }
    }
}

extension TwilioNumbersContracts.API.V1.Porting.Configuration: HTTP.Interface {}
