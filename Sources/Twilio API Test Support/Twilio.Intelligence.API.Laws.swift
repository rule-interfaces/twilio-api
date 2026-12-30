public import Twilio_API_Intelligence

extension Twilio.Intelligence.API {
    public enum Laws {}
}

extension Twilio.Intelligence.API.Laws {
    public static func reads(_ call: Twilio.Intelligence.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Twilio.Intelligence.API.router)
    }
}
