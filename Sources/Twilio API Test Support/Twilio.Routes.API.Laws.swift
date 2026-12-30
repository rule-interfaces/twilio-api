public import Twilio_API_Routes

extension Twilio.Routes.API {
    public enum Laws {}
}

extension Twilio.Routes.API.Laws {
    public static func reads(_ call: Twilio.Routes.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Twilio.Routes.API.router)
    }
}
