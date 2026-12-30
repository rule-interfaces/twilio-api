public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Twilio_API_Bulkexports_Types

extension TwilioBulkexportsContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Exports: Exports.Interface, Sendable {
        public protocol Interface {
            var days: TwilioBulkexportsContracts.API.V1.Exports.Days { get }
            var configuration: TwilioBulkexportsContracts.API.V1.Exports.Configuration { get }
            var jobs: TwilioBulkexportsContracts.API.V1.Exports.Jobs { get }
            func get(resourceType: String) async throws(Twilio.Bulkexports.Failure) -> Twilio.Bulkexports.Export
        }
    }
}

extension TwilioBulkexportsContracts.API.V1.Exports: HTTP.Interface {}

extension TwilioBulkexportsContracts.API.V1.Exports.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Exports"
        \.resourceType
    }
}
