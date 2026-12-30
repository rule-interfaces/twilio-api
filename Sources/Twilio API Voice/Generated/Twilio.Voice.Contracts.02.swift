public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioVoiceContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Archives: Archives.Interface, Sendable {
        public protocol Interface {
            var calls: TwilioVoiceContracts.API.V1.Archives.Calls { get }
        }
    }
}

extension TwilioVoiceContracts.API.V1.Archives: HTTP.Interface {}
