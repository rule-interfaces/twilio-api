public import Twilio_API_Memory_Types

extension Twilio.Memory.Path.V1.Store.Profiles {
    public struct Lookup: Sendable {
        package let contract: TwilioMemoryContracts.API
        package let storeId: String
    }
}

extension Twilio.Memory.Path.V1.Store.Profiles {
    public var lookup: Twilio.Memory.Path.V1.Store.Profiles.Lookup { .init(contract: contract, storeId: storeId) }
}

extension Twilio.Memory.Path.V1.Store.Profiles.Lookup {
    public func create(idType: String, value: String) async throws(Twilio.Memory.Failure) -> TwilioMemoryContracts.API.V1.Stores.Profiles.Lookup.Reply.Create {
        try await self.contract.v1.stores.profiles.lookup.create(storeId: self.storeId, TwilioMemoryContracts.API.V1.Stores.Profiles.Lookup.Request.Create(idType: idType, value: value))
    }
}
