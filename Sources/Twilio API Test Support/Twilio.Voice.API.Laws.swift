public import Twilio_API_Voice

extension Twilio.Voice.API {
    public enum Laws {}
}

extension Twilio.Voice.API.Laws {
    public static func reads(_ call: Twilio.Voice.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Twilio.Voice.API.router)
    }
}
