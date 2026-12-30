public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioVerifyContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SafeList: SafeList.Interface, Sendable {
        public protocol Interface {
            var numbers: TwilioVerifyContracts.API.V2.SafeList.Numbers { get }
        }
    }
}

extension TwilioVerifyContracts.API.V2.SafeList: HTTP.Interface {}
