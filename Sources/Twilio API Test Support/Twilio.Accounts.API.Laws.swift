public import Twilio_API_Accounts

extension Twilio.Accounts.API {
    public enum Laws {}
}

extension Twilio.Accounts.API.Laws {
    public static func reads(_ call: Twilio.Accounts.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Twilio.Accounts.API.router)
    }
}
