public import Twilio_API_Studio_Types

extension Twilio.Studio.Path.V2.Flows {
    public struct Validate: Sendable {
        package let contract: TwilioStudioContracts.API
    }
}

extension Twilio.Studio.Path.V2.Flows {
    public var validate: Twilio.Studio.Path.V2.Flows.Validate { .init(contract: contract) }
}

extension Twilio.Studio.Path.V2.Flows.Validate {
    public func create(
        friendlyName: String,
        status: TwilioStudioContracts.API.V2.Flows.Validate.Request.Create.Status,
        definition: [String: String],
        commitMessage: String? = nil
    ) async throws(Twilio.Studio.Failure) -> Twilio.Studio.V2FlowValidate {
        try await self.contract.v2.flows.validate.create(
            TwilioStudioContracts.API.V2.Flows.Validate.Request.Create(friendlyName: friendlyName, status: status, definition: definition, commitMessage: commitMessage)
        )
    }
}
