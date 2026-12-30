public import Twilio_API_Insights_Types

extension Twilio.Insights.Path.V1.Video.Room {
    public struct Participant: Sendable {
        package let contract: TwilioInsightsContracts.API
        package let roomSid: String
        package let participantSid: String
    }
}

extension Twilio.Insights.Path.V1.Video.Room {
    public func participant(_ participantSid: String) -> Twilio.Insights.Path.V1.Video.Room.Participant { .init(contract: contract, roomSid: roomSid, participantSid: participantSid) }
}

extension Twilio.Insights.Path.V1.Video.Room.Participant {
    public func get() async throws(Twilio.Insights.Failure) -> Twilio.Insights.V1VideoRoomSummaryVideoParticipantSummary {
        try await self.contract.v1.video.rooms.participants.get(roomSid: self.roomSid, participantSid: self.participantSid)
    }
}
