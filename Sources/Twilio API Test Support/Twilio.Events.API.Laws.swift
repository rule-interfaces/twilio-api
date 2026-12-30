public import Twilio_API_Events

extension Twilio.Events.API {
    public enum Laws {}
}

extension Twilio.Events.API.Laws {
    public static func reads(_ call: Twilio.Events.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Twilio.Events.API.router)
    }
}
