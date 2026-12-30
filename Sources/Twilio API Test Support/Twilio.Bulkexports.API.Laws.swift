public import Twilio_API_Bulkexports

extension Twilio.Bulkexports.API {
    public enum Laws {}
}

extension Twilio.Bulkexports.API.Laws {
    public static func reads(_ call: Twilio.Bulkexports.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Twilio.Bulkexports.API.router)
    }
}
