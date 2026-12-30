public import HTTP
public import HTTP_Router_Interface
public import Interface
public import Twilio_API_Contracts_1
public import Twilio_API_Contracts_2

extension TwilioContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var accounts: TwilioContracts.API.Accounts { get }
        }
    }
}

extension TwilioContracts.API: HTTP.Interface {}
