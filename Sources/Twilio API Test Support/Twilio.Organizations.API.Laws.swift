public import Twilio_API_Organizations

extension Twilio.Organizations.API {
    public enum Laws {}
}

extension Twilio.Organizations.API.Laws {
    public static func reads(_ call: Twilio.Organizations.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Twilio.Organizations.API.router)
    }
}
