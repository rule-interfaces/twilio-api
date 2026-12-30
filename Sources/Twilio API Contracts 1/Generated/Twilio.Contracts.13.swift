public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Twilio
public import Twilio_API_Types

extension TwilioContracts1.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Balance: Balance.Interface, Sendable {
        public protocol Interface {
            func get(accountSid: String) async throws(Twilio.Failure) -> Twilio.Balance
        }
    }
}

extension TwilioContracts1.Accounts.Balance: HTTP.Interface {}

extension TwilioContracts1.Accounts.Balance.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "Balance.json"
    }
}
