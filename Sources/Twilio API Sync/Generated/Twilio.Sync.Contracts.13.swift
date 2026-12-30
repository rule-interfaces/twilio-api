public import Twilio_API_Sync_Types

extension Twilio.Sync {
    public struct Path: Sendable {
        package let contract: TwilioSyncContracts.API

        public init(_ api: TwilioSyncContracts.API) { contract = api }
    }
}
