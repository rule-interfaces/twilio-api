public import Twilio_API

extension Twilio.API {
    public enum Laws {}
}

extension Twilio.API.Laws {
    public static func reads(_ call: Twilio.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Twilio.API.router)
    }
}
