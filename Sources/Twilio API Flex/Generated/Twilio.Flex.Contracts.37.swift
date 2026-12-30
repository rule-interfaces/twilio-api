public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioFlexContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var instances: TwilioFlexContracts.API.V2.Instances { get }
            var webChats: TwilioFlexContracts.API.V2.WebChats { get }
        }
    }
}

extension TwilioFlexContracts.API.V2: HTTP.Interface {}
