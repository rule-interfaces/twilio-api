public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Twilio_API_Lookups_Types

extension TwilioLookupsContracts.API.V2.Jobs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stop: Stop.Interface, Sendable {
        public protocol Interface {
            func update(jobSid: String) async throws(Twilio.Lookups.Failure) -> Twilio.Lookups.LookupJobResponse
        }
    }
}

extension TwilioLookupsContracts.API.V2.Jobs.Stop: HTTP.Interface {}

extension TwilioLookupsContracts.API.V2.Jobs.Stop.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v2/Jobs"
        \.jobSid
        "stop"
    }
}
