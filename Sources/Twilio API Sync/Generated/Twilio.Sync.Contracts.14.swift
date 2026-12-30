public import Twilio_API_Sync_Types

extension Twilio.Sync.Path {
    public struct V1: Sendable {
        package let contract: TwilioSyncContracts.API
    }
}

extension Twilio.Sync.Path {
    public var v1: Twilio.Sync.Path.V1 { .init(contract: contract) }
}
