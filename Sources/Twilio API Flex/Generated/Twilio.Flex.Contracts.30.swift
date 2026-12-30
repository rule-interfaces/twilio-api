public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioFlexContracts.API.V1.Account {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Provision: Provision.Interface, Sendable {
        public protocol Interface {
            var status: TwilioFlexContracts.API.V1.Account.Provision.Status { get }
        }
    }
}

extension TwilioFlexContracts.API.V1.Account.Provision: HTTP.Interface {}
