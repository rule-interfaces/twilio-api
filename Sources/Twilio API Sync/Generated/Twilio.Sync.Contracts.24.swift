public import Twilio_API_Sync_Types

extension Twilio.Sync.Path.V1.Service {
    public struct Stream: Sendable {
        package let contract: TwilioSyncContracts.API
        package let serviceSid: String
        package let streamSid: String
    }
}

extension Twilio.Sync.Path.V1.Service {
    public func stream(_ streamSid: String) -> Twilio.Sync.Path.V1.Service.Stream { .init(contract: contract, serviceSid: serviceSid, streamSid: streamSid) }
}

extension Twilio.Sync.Path.V1.Service.Stream {
    public func createMessage(data: [String: String]) async throws(Twilio.Sync.Failure) -> Twilio.Sync.ServiceSyncStreamStreamMessage {
        try await self.contract.v1.services.streams.createMessage(serviceSid: self.serviceSid, streamSid: self.streamSid, TwilioSyncContracts.API.V1.Services.Streams.Request.CreateMessage(data: data))
    }

    public func get() async throws(Twilio.Sync.Failure) -> Twilio.Sync.ServiceSyncStream { try await self.contract.v1.services.streams.get(serviceSid: self.serviceSid, streamSid: self.streamSid) }

    public func update(ttl: Int64? = nil) async throws(Twilio.Sync.Failure) -> Twilio.Sync.ServiceSyncStream {
        try await self.contract.v1.services.streams.update(serviceSid: self.serviceSid, streamSid: self.streamSid, TwilioSyncContracts.API.V1.Services.Streams.Request.Update(ttl: ttl))
    }

    public func delete() async throws(Twilio.Sync.Failure) { try await self.contract.v1.services.streams.delete(serviceSid: self.serviceSid, streamSid: self.streamSid) }
}
