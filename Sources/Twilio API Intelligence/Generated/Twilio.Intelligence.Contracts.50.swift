public import HTTP
public import HTTP_Router_Reply
public import JSON
public import Twilio_API_Intelligence_Types

extension Twilio.Intelligence.Path.V3.ControlPlane {
    public struct Operator: Sendable {
        package let contract: TwilioIntelligenceContracts.API
        package let id: String
    }
}

extension Twilio.Intelligence.Path.V3.ControlPlane {
    public func `operator`(_ id: String) -> Twilio.Intelligence.Path.V3.ControlPlane.Operator { .init(contract: contract, id: id) }
}

extension Twilio.Intelligence.Path.V3.ControlPlane.Operator {
    public func get() async throws(Twilio.Intelligence.Failure) -> TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.Get {
        try await self.contract.v3.controlPlane.operators.get(id: self.id).body
    }

    public func update(
        displayName: String,
        prompt: String,
        outputFormat: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Request.Update.OutputFormat,
        id: String? = nil,
        description: String? = nil,
        version: Int64? = nil,
        author: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Request.Update.Author? = nil,
        outputSchema: JSON? = nil,
        trainingExamples: [Twilio.Intelligence.OperatorTrainingExample]? = nil,
        context: Twilio.Intelligence.OperatorContext? = nil,
        parameters: [String: Twilio.Intelligence.OperatorParameter]? = nil,
        ifMatch: String? = nil
    ) async throws(Twilio.Intelligence.Failure) -> TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.Update {
        try await self.contract.v3.controlPlane.operators.update(
            id: self.id,
            TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Request.UpdateHeaders(ifMatch: ifMatch),
            TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Request.Update(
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

    public func delete() async throws(Twilio.Intelligence.Failure) { try await self.contract.v3.controlPlane.operators.delete(id: self.id) }

    public func getReply() async throws(Twilio.Intelligence.Failure)
        -> HTTP.Reply.Message<TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.GetHeaders, TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.Get>
    {
        try await self.contract.v3.controlPlane.operators.get(id: self.id)
    }

    public func updateReply(
        displayName: String,
        prompt: String,
        outputFormat: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Request.Update.OutputFormat,
        id: String? = nil,
        description: String? = nil,
        version: Int64? = nil,
        author: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Request.Update.Author? = nil,
        outputSchema: JSON? = nil,
        trainingExamples: [Twilio.Intelligence.OperatorTrainingExample]? = nil,
        context: Twilio.Intelligence.OperatorContext? = nil,
        parameters: [String: Twilio.Intelligence.OperatorParameter]? = nil,
        ifMatch: String? = nil
    ) async throws(Twilio.Intelligence.Failure)
        -> HTTP.Reply.Message<TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.UpdateHeaders, TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.Update>
    {
        try await self.contract.v3.controlPlane.operators.update(
            id: self.id,
            TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Request.UpdateHeaders(ifMatch: ifMatch),
            TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Request.Update(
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
