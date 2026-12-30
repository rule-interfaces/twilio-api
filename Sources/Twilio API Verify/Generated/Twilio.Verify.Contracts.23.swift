public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioVerifyContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var services: TwilioVerifyContracts.API.V2.Services { get }
            var forms: TwilioVerifyContracts.API.V2.Forms { get }
            var safeList: TwilioVerifyContracts.API.V2.SafeList { get }
            var attempts: TwilioVerifyContracts.API.V2.Attempts { get }
            var templates: TwilioVerifyContracts.API.V2.Templates { get }
        }
    }
}

extension TwilioVerifyContracts.API.V2: HTTP.Interface {}
