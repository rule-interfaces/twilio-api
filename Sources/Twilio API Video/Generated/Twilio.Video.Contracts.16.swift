public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioVideoContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var compositions: TwilioVideoContracts.API.V1.Compositions { get }
            var compositionHooks: TwilioVideoContracts.API.V1.CompositionHooks { get }
            var compositionSettings: TwilioVideoContracts.API.V1.CompositionSettings { get }
            var recordings: TwilioVideoContracts.API.V1.Recordings { get }
            var recordingSettings: TwilioVideoContracts.API.V1.RecordingSettings { get }
            var rooms: TwilioVideoContracts.API.V1.Rooms { get }
        }
    }
}

extension TwilioVideoContracts.API.V1: HTTP.Interface {}
