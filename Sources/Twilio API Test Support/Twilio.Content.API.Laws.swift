public import Twilio_API_Content

extension Twilio.Content.API {
    public enum Laws {}
}

extension Twilio.Content.API.Laws {
    public static func reads(_ call: Twilio.Content.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Twilio.Content.API.router)
    }
}
