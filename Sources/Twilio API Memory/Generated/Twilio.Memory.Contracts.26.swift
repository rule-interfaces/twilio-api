public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Memory_Types

extension Twilio.Memory.Path.V1.ControlPlane.Store {
    public struct IdentityResolutionSettings: Sendable {
        package let contract: TwilioMemoryContracts.API
        package let storeId: String
    }
}

extension Twilio.Memory.Path.V1.ControlPlane.Store {
    public var identityResolutionSettings: Twilio.Memory.Path.V1.ControlPlane.Store.IdentityResolutionSettings { .init(contract: contract, storeId: storeId) }
}

extension Twilio.Memory.Path.V1.ControlPlane.Store.IdentityResolutionSettings {
    public func get() async throws(Twilio.Memory.Failure) -> Twilio.Memory.IdentityResolutionSettings {
        try await self.contract.v1.controlPlane.stores.identityResolutionSettings.get(storeId: self.storeId).body
    }

    public func update(
        identifierConfigs: [Twilio.Memory.IdentifierConfig],
        matchingRules: [String],
        ifMatch: String? = nil
    ) async throws(Twilio.Memory.Failure) -> TwilioMemoryContracts.API.V1.ControlPlane.Stores.IdentityResolutionSettings.Reply.Update {
        try await self.contract.v1.controlPlane.stores.identityResolutionSettings.update(
            storeId: self.storeId,
            TwilioMemoryContracts.API.V1.ControlPlane.Stores.IdentityResolutionSettings.Request.UpdateHeaders(ifMatch: ifMatch),
            TwilioMemoryContracts.API.V1.ControlPlane.Stores.IdentityResolutionSettings.Request.Update(identifierConfigs: identifierConfigs, matchingRules: matchingRules)
        ).body
    }

    public func getReply() async throws(Twilio.Memory.Failure)
        -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.ControlPlane.Stores.IdentityResolutionSettings.Reply.GetHeaders, Twilio.Memory.IdentityResolutionSettings>
    {
        try await self.contract.v1.controlPlane.stores.identityResolutionSettings.get(storeId: self.storeId)
    }

    public func updateReply(
        identifierConfigs: [Twilio.Memory.IdentifierConfig],
        matchingRules: [String],
        ifMatch: String? = nil
    ) async throws(Twilio.Memory.Failure)
        -> HTTP.Reply.Message<
            TwilioMemoryContracts.API.V1.ControlPlane.Stores.IdentityResolutionSettings.Reply.UpdateHeaders,
            TwilioMemoryContracts.API.V1.ControlPlane.Stores.IdentityResolutionSettings.Reply.Update
        >
    {
        try await self.contract.v1.controlPlane.stores.identityResolutionSettings.update(
            storeId: self.storeId,
            TwilioMemoryContracts.API.V1.ControlPlane.Stores.IdentityResolutionSettings.Request.UpdateHeaders(ifMatch: ifMatch),
            TwilioMemoryContracts.API.V1.ControlPlane.Stores.IdentityResolutionSettings.Request.Update(identifierConfigs: identifierConfigs, matchingRules: matchingRules)
        )
    }
}
