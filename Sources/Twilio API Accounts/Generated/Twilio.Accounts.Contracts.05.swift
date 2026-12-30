public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioAccountsContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ComplianceSignals: ComplianceSignals.Interface, Sendable {
        public protocol Interface {
            var check: TwilioAccountsContracts.API.V1.ComplianceSignals.Check { get }
        }
    }
}

extension TwilioAccountsContracts.API.V1.ComplianceSignals: HTTP.Interface {}
