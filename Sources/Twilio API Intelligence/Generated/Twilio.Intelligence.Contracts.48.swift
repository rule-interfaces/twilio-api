public import HTTP
public import HTTP_Router_Reply
public import JSON
public import Twilio_API_Intelligence_Types

extension Twilio.Intelligence.Path.V3.ControlPlane {
    public struct Operators: Sendable {
        package let contract: TwilioIntelligenceContracts.API
    }
}

extension Twilio.Intelligence.Path.V3.ControlPlane {
    public var operators: Twilio.Intelligence.Path.V3.ControlPlane.Operators { .init(contract: contract) }
}

extension Twilio.Intelligence.Path.V3.ControlPlane.Operators {
    public func list(pageSize: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Intelligence.Failure) -> TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.List {
        try await self.contract.v3.controlPlane.operators.list(TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Request.ListQuery(pageSize: pageSize, pageToken: pageToken))
    }

    public func create(
        displayName: String,
        prompt: String,
        outputFormat: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Request.Create.OutputFormat,
        id: String? = nil,
        description: String? = nil,
        version: Int64? = nil,
        author: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Request.Create.Author? = nil,
        outputSchema: JSON? = nil,
        trainingExamples: [Twilio.Intelligence.OperatorTrainingExample]? = nil,
        context: Twilio.Intelligence.OperatorContext? = nil,
        parameters: [String: Twilio.Intelligence.OperatorParameter]? = nil
    ) async throws(Twilio.Intelligence.Failure) -> TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.Create {
        try await self.contract.v3.controlPlane.operators.create(
            TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Request.Create(
                displayName: displayName,
                prompt: prompt,
                outputFormat: outputFormat,
                id: id,
                description: description,
                version: version,
                author: author,
                outputSchema: outputSchema,
                trainingExamples: trainingExamples,
                context: context,
                parameters: parameters
            )
        ).body
    }

    public func createReply(
        displayName: String,
        prompt: String,
        outputFormat: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Request.Create.OutputFormat,
        id: String? = nil,
        description: String? = nil,
        version: Int64? = nil,
        author: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Request.Create.Author? = nil,
        outputSchema: JSON? = nil,
        trainingExamples: [Twilio.Intelligence.OperatorTrainingExample]? = nil,
        context: Twilio.Intelligence.OperatorContext? = nil,
        parameters: [String: Twilio.Intelligence.OperatorParameter]? = nil
    ) async throws(Twilio.Intelligence.Failure)
        -> HTTP.Reply.Message<TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.CreateHeaders, TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.Create>
    {
        try await self.contract.v3.controlPlane.operators.create(
            TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Request.Create(
                displayName: displayName,
                prompt: prompt,
                outputFormat: outputFormat,
                id: id,
                description: description,
                version: version,
                author: author,
                outputSchema: outputSchema,
                trainingExamples: trainingExamples,
                context: context,
                parameters: parameters
            )
        )
    }
}
