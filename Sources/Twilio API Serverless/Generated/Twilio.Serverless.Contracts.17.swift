public import Twilio_API_Serverless_Types

extension Twilio.Serverless.Path {
    public struct V1: Sendable {
        package let contract: TwilioServerlessContracts.API
    }
}

extension Twilio.Serverless.Path {
    public var v1: Twilio.Serverless.Path.V1 { .init(contract: contract) }
}
