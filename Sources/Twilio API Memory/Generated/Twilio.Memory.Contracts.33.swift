public import JSON
public import Twilio_API_Memory_Types

extension Twilio.Memory.Path.V1.Store {
    public struct Profiles: Sendable {
        package let contract: TwilioMemoryContracts.API
        package let storeId: String
    }
}

extension Twilio.Memory.Path.V1.Store {
    public var profiles: Twilio.Memory.Path.V1.Store.Profiles { .init(contract: contract, storeId: storeId) }
}

extension Twilio.Memory.Path.V1.Store.Profiles {
    public func list(
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        orderBy: TwilioMemoryContracts.API.V1.Stores.Profiles.Request.ListQuery.OrderBy? = nil
    ) async throws(Twilio.Memory.Failure) -> TwilioMemoryContracts.API.V1.Stores.Profiles.Reply.List {
        try await self.contract.v1.stores.profiles.list(
            storeId: self.storeId,
            TwilioMemoryContracts.API.V1.Stores.Profiles.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, orderBy: orderBy)
        )
    }

    public func create(traits: [String: [String: JSON]]? = nil) async throws(Twilio.Memory.Failure) -> TwilioMemoryContracts.API.V1.Stores.Profiles.Reply.Create {
        try await self.contract.v1.stores.profiles.create(storeId: self.storeId, TwilioMemoryContracts.API.V1.Stores.Profiles.Request.Create(traits: traits))
    }
}
