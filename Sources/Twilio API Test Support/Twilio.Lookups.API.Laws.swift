public import Twilio_API_Lookups

extension Twilio.Lookups.API {
    public enum Laws {}
}

extension Twilio.Lookups.API.Laws {
    public static func reads(_ call: Twilio.Lookups.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Twilio.Lookups.API.router)
    }
}
