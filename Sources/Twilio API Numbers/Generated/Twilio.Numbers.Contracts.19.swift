public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioNumbersContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var hostedNumber: TwilioNumbersContracts.API.V1.HostedNumber { get }
            var porting: TwilioNumbersContracts.API.V1.Porting { get }
            var signingRequest: TwilioNumbersContracts.API.V1.SigningRequest { get }
            var senderIdRegistrations: TwilioNumbersContracts.API.V1.SenderIdRegistrations { get }
            var callerIds: TwilioNumbersContracts.API.V1.CallerIds { get }
        }
    }
}

extension TwilioNumbersContracts.API.V1: HTTP.Interface {}
