public import Twilio_API_Memory_Types

extension Twilio.Memory.Path.V1.Store.Profile {
    public struct Identifiers: Sendable {
        package let contract: TwilioMemoryContracts.API
        package let storeId: String
        package let profileId: String
    }
}

extension Twilio.Memory.Path.V1.Store.Profile {
    public var identifiers: Twilio.Memory.Path.V1.Store.Profile.Identifiers { .init(contract: contract, storeId: storeId, profileId: profileId) }
}

extension Twilio.Memory.Path.V1.Store.Profile.Identifiers {
    public func list() async throws(Twilio.Memory.Failure) -> TwilioMemoryContracts.API.V1.Stores.Profiles.Identifiers.Reply.List {
        try await self.contract.v1.stores.profiles.identifiers.list(storeId: self.storeId, profileId: self.profileId)
    }

    public func create(idType: String, value: String) async throws(Twilio.Memory.Failure) -> TwilioMemoryContracts.API.V1.Stores.Profiles.Identifiers.Reply.Create {
        try await self.contract.v1.stores.profiles.identifiers.create(
            storeId: self.storeId,
            profileId: self.profileId,
            TwilioMemoryContracts.API.V1.Stores.Profiles.Identifiers.Request.Create(idType: idType, value: value)
        )
    }
}
