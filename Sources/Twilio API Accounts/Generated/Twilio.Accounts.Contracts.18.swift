public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioAccountsContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SafeList: SafeList.Interface, Sendable {
        public protocol Interface {
            var numbers: TwilioAccountsContracts.API.V1.SafeList.Numbers { get }
        }
    }
}

extension TwilioAccountsContracts.API.V1.SafeList: HTTP.Interface {}
