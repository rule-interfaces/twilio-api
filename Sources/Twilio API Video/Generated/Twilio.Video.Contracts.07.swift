public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioVideoContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RecordingSettings: RecordingSettings.Interface, Sendable {
        public protocol Interface {
            var `default`: TwilioVideoContracts.API.V1.RecordingSettings.Default { get }
        }
    }
}

extension TwilioVideoContracts.API.V1.RecordingSettings: HTTP.Interface {}
