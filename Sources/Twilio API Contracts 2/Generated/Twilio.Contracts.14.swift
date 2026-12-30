public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioContracts2.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SMS: SMS.Interface, Sendable {
        public protocol Interface {
            var shortCodes: TwilioContracts2.Accounts.SMS.ShortCodes { get }
        }
    }
}

extension TwilioContracts2.Accounts.SMS: HTTP.Interface {}
