public import Twilio_API_Preview

extension Twilio.Preview.API {
    public enum Laws {}
}

extension Twilio.Preview.API.Laws {
    public static func reads(_ call: Twilio.Preview.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Twilio.Preview.API.router)
    }
}
