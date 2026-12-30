public import Twilio_API_Insights_Types

extension Twilio.Insights.Path.V1.Video {
    public struct Room: Sendable {
        package let contract: TwilioInsightsContracts.API
        package let roomSid: String
    }
}

extension Twilio.Insights.Path.V1.Video {
    public func room(_ roomSid: String) -> Twilio.Insights.Path.V1.Video.Room { .init(contract: contract, roomSid: roomSid) }
}

extension Twilio.Insights.Path.V1.Video.Room {
    public func get() async throws(Twilio.Insights.Failure) -> Twilio.Insights.V1VideoRoomSummary { try await self.contract.v1.video.rooms.get(roomSid: self.roomSid) }
}
