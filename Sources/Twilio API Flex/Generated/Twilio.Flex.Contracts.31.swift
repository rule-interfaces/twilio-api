public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioFlexContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Account: Account.Interface, Sendable {
        public protocol Interface {
            var provision: TwilioFlexContracts.API.V1.Account.Provision { get }
        }
    }
}

extension TwilioFlexContracts.API.V1.Account: HTTP.Interface {}
