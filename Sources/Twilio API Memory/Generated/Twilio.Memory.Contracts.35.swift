public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Memory_Types

extension Twilio.Memory.Path.V1.Store.Profiles {
    public struct Bulk: Sendable {
        package let contract: TwilioMemoryContracts.API
        package let storeId: String
    }
}

extension Twilio.Memory.Path.V1.Store.Profiles {
    public var bulk: Twilio.Memory.Path.V1.Store.Profiles.Bulk { .init(contract: contract, storeId: storeId) }
}

extension Twilio.Memory.Path.V1.Store.Profiles.Bulk {
    public func update(profiles: [Twilio.Memory.ProfileData]? = nil) async throws(Twilio.Memory.Failure) -> Twilio.Memory.BulkOperationCreatedResponse {
        try await self.contract.v1.stores.profiles.bulk.update(storeId: self.storeId, TwilioMemoryContracts.API.V1.Stores.Profiles.Bulk.Request.Update(profiles: profiles)).body
    }

    public func updateReply(
        profiles: [Twilio.Memory.ProfileData]? = nil
    ) async throws(Twilio.Memory.Failure) -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.Stores.Profiles.Bulk.Reply.UpdateHeaders, Twilio.Memory.BulkOperationCreatedResponse> {
        try await self.contract.v1.stores.profiles.bulk.update(storeId: self.storeId, TwilioMemoryContracts.API.V1.Stores.Profiles.Bulk.Request.Update(profiles: profiles))
    }
}
