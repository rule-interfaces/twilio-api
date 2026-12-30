public import Twilio_API_Bulkexports_Types

extension Twilio.Bulkexports {
    public struct Path: Sendable {
        package let contract: TwilioBulkexportsContracts.API

        public init(_ api: TwilioBulkexportsContracts.API) { contract = api }
    }
}
