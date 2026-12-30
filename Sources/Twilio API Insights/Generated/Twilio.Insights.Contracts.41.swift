public import Twilio_API_Insights_Types

extension Twilio.Insights.Path.V1.Video.Room {
    public struct Participants: Sendable {
        package let contract: TwilioInsightsContracts.API
        package let roomSid: String
    }
}

extension Twilio.Insights.Path.V1.Video.Room {
    public var participants: Twilio.Insights.Path.V1.Video.Room.Participants { .init(contract: contract, roomSid: roomSid) }
}

extension Twilio.Insights.Path.V1.Video.Room.Participants {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Insights.Failure) -> TwilioInsightsContracts.API.V1.Video.Rooms.Participants.Reply.List {
        try await self.contract.v1.video.rooms.participants.list(
            roomSid: self.roomSid,
            TwilioInsightsContracts.API.V1.Video.Rooms.Participants.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
