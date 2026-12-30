public import Twilio_API_Video_Types

extension Twilio.Video.Path.V1.Room {
    public struct RecordingRules: Sendable {
        package let contract: TwilioVideoContracts.API
        package let roomSid: String
    }
}

extension Twilio.Video.Path.V1.Room {
    public var recordingRules: Twilio.Video.Path.V1.Room.RecordingRules { .init(contract: contract, roomSid: roomSid) }
}

extension Twilio.Video.Path.V1.Room.RecordingRules {
    public func get() async throws(Twilio.Video.Failure) -> Twilio.Video.RoomRecordingRule { try await self.contract.v1.rooms.recordingRules.get(roomSid: self.roomSid) }

    public func update(rules: [String: String]? = nil) async throws(Twilio.Video.Failure) -> Twilio.Video.RoomRecordingRule {
        try await self.contract.v1.rooms.recordingRules.update(roomSid: self.roomSid, TwilioVideoContracts.API.V1.Rooms.RecordingRules.Request.Update(rules: rules))
    }
}
