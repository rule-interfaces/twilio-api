public import Twilio_API_Video_Types

extension Twilio.Video.Path.V1 {
    public struct Room: Sendable {
        package let contract: TwilioVideoContracts.API
        package let roomSid: String
    }
}

extension Twilio.Video.Path.V1 {
    public func room(_ roomSid: String) -> Twilio.Video.Path.V1.Room { .init(contract: contract, roomSid: roomSid) }
}

extension Twilio.Video.Path.V1.Room {
    public func get() async throws(Twilio.Video.Failure) -> Twilio.Video.Room { try await self.contract.v1.rooms.get(roomSid: self.roomSid) }

    public func update(status: TwilioVideoContracts.API.V1.Rooms.Request.Update.Status) async throws(Twilio.Video.Failure) -> Twilio.Video.Room {
        try await self.contract.v1.rooms.update(roomSid: self.roomSid, TwilioVideoContracts.API.V1.Rooms.Request.Update(status: status))
    }
}
