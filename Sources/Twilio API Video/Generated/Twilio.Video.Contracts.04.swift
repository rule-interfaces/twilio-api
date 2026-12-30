public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioVideoContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CompositionSettings: CompositionSettings.Interface, Sendable {
        public protocol Interface {
            var `default`: TwilioVideoContracts.API.V1.CompositionSettings.Default { get }
        }
    }
}

extension TwilioVideoContracts.API.V1.CompositionSettings: HTTP.Interface {}
