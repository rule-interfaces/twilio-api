public import Twilio_API_Trunking

extension Twilio.Trunking.API {
    public enum Laws {}
}

extension Twilio.Trunking.API.Laws {
    public static func reads(_ call: Twilio.Trunking.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Twilio.Trunking.API.router)
    }
}
