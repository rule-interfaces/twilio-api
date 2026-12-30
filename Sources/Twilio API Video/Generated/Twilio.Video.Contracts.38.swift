public import Twilio_API_Video_Types

extension Twilio.Video.Path.V1.Room.Participant {
    public struct SubscribeRules: Sendable {
        package let contract: TwilioVideoContracts.API
        package let roomSid: String
        package let participantSid: String
    }
}

extension Twilio.Video.Path.V1.Room.Participant {
    public var subscribeRules: Twilio.Video.Path.V1.Room.Participant.SubscribeRules { .init(contract: contract, roomSid: roomSid, participantSid: participantSid) }
}

extension Twilio.Video.Path.V1.Room.Participant.SubscribeRules {
    public func get() async throws(Twilio.Video.Failure) -> Twilio.Video.RoomParticipantSubscribeRule {
        try await self.contract.v1.rooms.participants.subscribeRules.get(roomSid: self.roomSid, participantSid: self.participantSid)
    }

    public func update(rules: [String: String]? = nil) async throws(Twilio.Video.Failure) -> Twilio.Video.RoomParticipantSubscribeRule {
        try await self.contract.v1.rooms.participants.subscribeRules.update(
            roomSid: self.roomSid,
            participantSid: self.participantSid,
            TwilioVideoContracts.API.V1.Rooms.Participants.SubscribeRules.Request.Update(rules: rules)
        )
    }
}
