public import Twilio_API_Memory_Types

extension Twilio.Memory.Path.V1.Store.Profile {
    public struct Identifier: Sendable {
        package let contract: TwilioMemoryContracts.API
        package let storeId: String
        package let profileId: String
        package let idType: String
    }
}

extension Twilio.Memory.Path.V1.Store.Profile {
    public func identifier(_ idType: String) -> Twilio.Memory.Path.V1.Store.Profile.Identifier { .init(contract: contract, storeId: storeId, profileId: profileId, idType: idType) }
}

extension Twilio.Memory.Path.V1.Store.Profile.Identifier {
    public func get() async throws(Twilio.Memory.Failure) -> Twilio.Memory.IdentifierSet {
        try await self.contract.v1.stores.profiles.identifiers.get(storeId: self.storeId, profileId: self.profileId, idType: self.idType)
    }

    public func update(idType: String, oldValue: String, newValue: String) async throws(Twilio.Memory.Failure) -> TwilioMemoryContracts.API.V1.Stores.Profiles.Identifiers.Reply.Update {
        try await self.contract.v1.stores.profiles.identifiers.update(
            storeId: self.storeId,
            profileId: self.profileId,
            idType: self.idType,
            TwilioMemoryContracts.API.V1.Stores.Profiles.Identifiers.Request.Update(idType: idType, oldValue: oldValue, newValue: newValue)
        )
    }

    public func delete(removeAll: Bool? = nil) async throws(Twilio.Memory.Failure) -> TwilioMemoryContracts.API.V1.Stores.Profiles.Identifiers.Reply.Delete {
        try await self.contract.v1.stores.profiles.identifiers.delete(
            storeId: self.storeId,
            profileId: self.profileId,
            idType: self.idType,
            TwilioMemoryContracts.API.V1.Stores.Profiles.Identifiers.Request.DeleteQuery(removeAll: removeAll)
        )
    }
}
