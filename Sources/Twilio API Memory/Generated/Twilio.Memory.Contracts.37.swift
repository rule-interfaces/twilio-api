public import Twilio_API_Memory_Types

extension Twilio.Memory.Path.V1.Store.Profiles {
    public struct Import: Sendable {
        package let contract: TwilioMemoryContracts.API
        package let storeId: String
        package let importId: String
    }
}

extension Twilio.Memory.Path.V1.Store.Profiles {
    public func `import`(_ importId: String) -> Twilio.Memory.Path.V1.Store.Profiles.Import { .init(contract: contract, storeId: storeId, importId: importId) }
}

extension Twilio.Memory.Path.V1.Store.Profiles.Import {
    public func get() async throws(Twilio.Memory.Failure) -> TwilioMemoryContracts.API.V1.Stores.Profiles.Imports.Reply.Get {
        try await self.contract.v1.stores.profiles.imports.get(storeId: self.storeId, importId: self.importId)
    }
}
