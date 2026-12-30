public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioContracts2.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usage: Usage.Interface, Sendable {
        public protocol Interface {
            var records: TwilioContracts2.Accounts.Usage.Records { get }
            var triggers: TwilioContracts2.Accounts.Usage.Triggers { get }
        }
    }
}

extension TwilioContracts2.Accounts.Usage: HTTP.Interface {}
