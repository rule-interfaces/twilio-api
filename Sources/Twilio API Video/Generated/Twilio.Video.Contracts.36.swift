public import Twilio_API_Video_Types

extension Twilio.Video.Path.V1.Room {
    public struct Participant: Sendable {
        package let contract: TwilioVideoContracts.API
        package let roomSid: String
        package let participantSid: String
    }
}

extension Twilio.Video.Path.V1.Room {
    public func participant(_ participantSid: String) -> Twilio.Video.Path.V1.Room.Participant { .init(contract: contract, roomSid: roomSid, participantSid: participantSid) }
}

extension Twilio.Video.Path.V1.Room.Participant {
    public func get() async throws(Twilio.Video.Failure) -> Twilio.Video.RoomParticipant {
        try await self.contract.v1.rooms.participants.get(roomSid: self.roomSid, participantSid: self.participantSid)
    }

    public func update(status: TwilioVideoContracts.API.V1.Rooms.Participants.Request.Update.Status? = nil) async throws(Twilio.Video.Failure) -> Twilio.Video.RoomParticipant {
        try await self.contract.v1.rooms.participants.update(roomSid: self.roomSid, participantSid: self.participantSid, TwilioVideoContracts.API.V1.Rooms.Participants.Request.Update(status: status))
    }

    public func anonymize() async throws(Twilio.Video.Failure) -> Twilio.Video.RoomParticipantAnonymize {
        try await self.contract.v1.rooms.participants.anonymize(roomSid: self.roomSid, participantSid: self.participantSid)
    }
}
