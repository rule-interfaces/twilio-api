public import Twilio_API_Video_Types

extension Twilio.Video.Path.V1.Room {
    public struct Transcription: Sendable {
        package let contract: TwilioVideoContracts.API
        package let roomSid: String
        package let ttid: String
    }
}

extension Twilio.Video.Path.V1.Room {
    public func transcription(_ ttid: String) -> Twilio.Video.Path.V1.Room.Transcription { .init(contract: contract, roomSid: roomSid, ttid: ttid) }
}

extension Twilio.Video.Path.V1.Room.Transcription {
    public func get() async throws(Twilio.Video.Failure) -> Twilio.Video.RoomTranscriptions { try await self.contract.v1.rooms.transcriptions.get(roomSid: self.roomSid, ttid: self.ttid) }

    public func update(
        status: TwilioVideoContracts.API.V1.Rooms.Transcriptions.Request.Update.Status? = nil,
        configuration: [String: String]? = nil
    ) async throws(Twilio.Video.Failure) -> Twilio.Video.RoomTranscriptions {
        try await self.contract.v1.rooms.transcriptions.update(
            roomSid: self.roomSid,
            ttid: self.ttid,
            TwilioVideoContracts.API.V1.Rooms.Transcriptions.Request.Update(status: status, configuration: configuration)
        )
    }
}
