public import Twilio_API_Video_Types

extension Twilio.Video.Path.V1.Room {
    public struct Recording: Sendable {
        package let contract: TwilioVideoContracts.API
        package let roomSid: String
        package let sid: String
    }
}

extension Twilio.Video.Path.V1.Room {
    public func recording(_ sid: String) -> Twilio.Video.Path.V1.Room.Recording { .init(contract: contract, roomSid: roomSid, sid: sid) }
}

extension Twilio.Video.Path.V1.Room.Recording {
    public func get() async throws(Twilio.Video.Failure) -> Twilio.Video.RoomRecording { try await self.contract.v1.rooms.recordings.get(roomSid: self.roomSid, sid: self.sid) }

    public func delete() async throws(Twilio.Video.Failure) { try await self.contract.v1.rooms.recordings.delete(roomSid: self.roomSid, sid: self.sid) }
}
