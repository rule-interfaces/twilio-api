public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioFlexContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Instances: Instances.Interface, Sendable {
        public protocol Interface {
            var users: TwilioFlexContracts.API.V2.Instances.Users { get }
        }
    }
}

extension TwilioFlexContracts.API.V2.Instances: HTTP.Interface {}
