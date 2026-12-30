public import Twilio_API_Video

extension Twilio.Video.API {
    public enum Laws {}
}

extension Twilio.Video.API.Laws {
    public static func reads(_ call: Twilio.Video.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Twilio.Video.API.router)
    }
}
