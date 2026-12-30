public import Twilio_API_Video_Types

extension Twilio.Video.Path.V1.Room.Participant {
    public struct SubscribedTracks: Sendable {
        package let contract: TwilioVideoContracts.API
        package let roomSid: String
        package let participantSid: String
    }
}

extension Twilio.Video.Path.V1.Room.Participant {
    public var subscribedTracks: Twilio.Video.Path.V1.Room.Participant.SubscribedTracks { .init(contract: contract, roomSid: roomSid, participantSid: participantSid) }
}

extension Twilio.Video.Path.V1.Room.Participant.SubscribedTracks {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Video.Failure) -> TwilioVideoContracts.API.V1.Rooms.Participants.SubscribedTracks.Reply.List {
        try await self.contract.v1.rooms.participants.subscribedTracks.list(
            roomSid: self.roomSid,
            participantSid: self.participantSid,
            TwilioVideoContracts.API.V1.Rooms.Participants.SubscribedTracks.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
