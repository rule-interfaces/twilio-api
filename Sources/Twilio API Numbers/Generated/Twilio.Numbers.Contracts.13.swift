public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioNumbersContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SigningRequest: SigningRequest.Interface, Sendable {
        public protocol Interface {
            var configuration: TwilioNumbersContracts.API.V1.SigningRequest.Configuration { get }
        }
    }
}

extension TwilioNumbersContracts.API.V1.SigningRequest: HTTP.Interface {}
