public import Twilio_API_Video_Types

extension Twilio.Video.Path.V1.Room.Participant {
    public struct PublishedTrack: Sendable {
        package let contract: TwilioVideoContracts.API
        package let roomSid: String
        package let participantSid: String
        package let sid: String
    }
}

extension Twilio.Video.Path.V1.Room.Participant {
    public func publishedTrack(_ sid: String) -> Twilio.Video.Path.V1.Room.Participant.PublishedTrack { .init(contract: contract, roomSid: roomSid, participantSid: participantSid, sid: sid) }
}

extension Twilio.Video.Path.V1.Room.Participant.PublishedTrack {
    public func get() async throws(Twilio.Video.Failure) -> Twilio.Video.RoomParticipantPublishedTrack {
        try await self.contract.v1.rooms.participants.publishedTracks.get(roomSid: self.roomSid, participantSid: self.participantSid, sid: self.sid)
    }
}
