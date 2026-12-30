public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3986
public import Twilio
public import Twilio_API_Types

extension TwilioContracts1.Accounts.Calls {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Streams: Streams.Interface, Sendable {
        public protocol Interface {
            func update(accountSid: String, callSid: String, sid: String, _ request: TwilioContracts1.Accounts.Calls.Streams.Request.Update) async throws(Twilio.Failure) -> Twilio.CallStream
            func create(accountSid: String, callSid: String, _ request: TwilioContracts1.Accounts.Calls.Streams.Request.Create) async throws(Twilio.Failure) -> Twilio.CallStream
        }
    }
}

extension TwilioContracts1.Accounts.Calls.Streams: HTTP.Interface {}

extension TwilioContracts1.Accounts.Calls.Streams.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2010-04-01/Accounts"
        \.accountSid
        "Calls"
        \.callSid
        "Streams.json"
        HTTP.Body.form(TwilioContracts1.Accounts.Calls.Streams.Request.Create.self)
    }
}

extension TwilioContracts1.Accounts.Calls.Streams.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2010-04-01/Accounts"
        \.accountSid
        "Calls"
        \.callSid
        "Streams"
        HTTP.Segment.Value<String>(ending: ".json")
        HTTP.Body.form(TwilioContracts1.Accounts.Calls.Streams.Request.Update.self)
    }
}

extension TwilioContracts1.Accounts.Calls.Streams {
    public enum Request {}
}

extension TwilioContracts1.Accounts.Calls.Streams.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("Url")
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("Name")
        public var name: String?
        @Named("Track")
        public var track: TwilioContracts1.Accounts.Calls.Streams.Request.Create.Track?
        @Named("StatusCallback")
        public var statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("StatusCallbackMethod")
        public var statusCallbackMethod: TwilioContracts1.Accounts.Calls.Streams.Request.Create.StatusCallbackMethod?
        @Named("Parameter1.Name")
        public var parameter1Name: String?
        @Named("Parameter1.Value")
        public var parameter1Value: String?
        @Named("Parameter2.Name")
        public var parameter2Name: String?
        @Named("Parameter2.Value")
        public var parameter2Value: String?
        @Named("Parameter3.Name")
        public var parameter3Name: String?
        @Named("Parameter3.Value")
        public var parameter3Value: String?
        @Named("Parameter4.Name")
        public var parameter4Name: String?
        @Named("Parameter4.Value")
        public var parameter4Value: String?
        @Named("Parameter5.Name")
        public var parameter5Name: String?
        @Named("Parameter5.Value")
        public var parameter5Value: String?
        @Named("Parameter6.Name")
        public var parameter6Name: String?
        @Named("Parameter6.Value")
        public var parameter6Value: String?
        @Named("Parameter7.Name")
        public var parameter7Name: String?
        @Named("Parameter7.Value")
        public var parameter7Value: String?
        @Named("Parameter8.Name")
        public var parameter8Name: String?
        @Named("Parameter8.Value")
        public var parameter8Value: String?
        @Named("Parameter9.Name")
        public var parameter9Name: String?
        @Named("Parameter9.Value")
        public var parameter9Value: String?
        @Named("Parameter10.Name")
        public var parameter10Name: String?
        @Named("Parameter10.Value")
        public var parameter10Value: String?
        @Named("Parameter11.Name")
        public var parameter11Name: String?
        @Named("Parameter11.Value")
        public var parameter11Value: String?
        @Named("Parameter12.Name")
        public var parameter12Name: String?
        @Named("Parameter12.Value")
        public var parameter12Value: String?
        @Named("Parameter13.Name")
        public var parameter13Name: String?
        @Named("Parameter13.Value")
        public var parameter13Value: String?
        @Named("Parameter14.Name")
        public var parameter14Name: String?
        @Named("Parameter14.Value")
        public var parameter14Value: String?
        @Named("Parameter15.Name")
        public var parameter15Name: String?
        @Named("Parameter15.Value")
        public var parameter15Value: String?
        @Named("Parameter16.Name")
        public var parameter16Name: String?
        @Named("Parameter16.Value")
        public var parameter16Value: String?
        @Named("Parameter17.Name")
        public var parameter17Name: String?
        @Named("Parameter17.Value")
        public var parameter17Value: String?
        @Named("Parameter18.Name")
        public var parameter18Name: String?
        @Named("Parameter18.Value")
        public var parameter18Value: String?
        @Named("Parameter19.Name")
        public var parameter19Name: String?
        @Named("Parameter19.Value")
        public var parameter19Value: String?
        @Named("Parameter20.Name")
        public var parameter20Name: String?
        @Named("Parameter20.Value")
        public var parameter20Value: String?
        @Named("Parameter21.Name")
        public var parameter21Name: String?
        @Named("Parameter21.Value")
        public var parameter21Value: String?
        @Named("Parameter22.Name")
        public var parameter22Name: String?
        @Named("Parameter22.Value")
        public var parameter22Value: String?
        @Named("Parameter23.Name")
        public var parameter23Name: String?
        @Named("Parameter23.Value")
        public var parameter23Value: String?
        @Named("Parameter24.Name")
        public var parameter24Name: String?
        @Named("Parameter24.Value")
        public var parameter24Value: String?
        @Named("Parameter25.Name")
        public var parameter25Name: String?
        @Named("Parameter25.Value")
        public var parameter25Value: String?
        @Named("Parameter26.Name")
        public var parameter26Name: String?
        @Named("Parameter26.Value")
        public var parameter26Value: String?
        @Named("Parameter27.Name")
        public var parameter27Name: String?
        @Named("Parameter27.Value")
        public var parameter27Value: String?
        @Named("Parameter28.Name")
        public var parameter28Name: String?
        @Named("Parameter28.Value")
        public var parameter28Value: String?
        @Named("Parameter29.Name")
        public var parameter29Name: String?
        @Named("Parameter29.Value")
        public var parameter29Value: String?
        @Named("Parameter30.Name")
        public var parameter30Name: String?
        @Named("Parameter30.Value")
        public var parameter30Value: String?
        @Named("Parameter31.Name")
        public var parameter31Name: String?
        @Named("Parameter31.Value")
        public var parameter31Value: String?
        @Named("Parameter32.Name")
        public var parameter32Name: String?
        @Named("Parameter32.Value")
        public var parameter32Value: String?
        @Named("Parameter33.Name")
        public var parameter33Name: String?
        @Named("Parameter33.Value")
        public var parameter33Value: String?
        @Named("Parameter34.Name")
        public var parameter34Name: String?
        @Named("Parameter34.Value")
        public var parameter34Value: String?
        @Named("Parameter35.Name")
        public var parameter35Name: String?
        @Named("Parameter35.Value")
        public var parameter35Value: String?
        @Named("Parameter36.Name")
        public var parameter36Name: String?
        @Named("Parameter36.Value")
        public var parameter36Value: String?
        @Named("Parameter37.Name")
        public var parameter37Name: String?
        @Named("Parameter37.Value")
        public var parameter37Value: String?
        @Named("Parameter38.Name")
        public var parameter38Name: String?
        @Named("Parameter38.Value")
        public var parameter38Value: String?
        @Named("Parameter39.Name")
        public var parameter39Name: String?
        @Named("Parameter39.Value")
        public var parameter39Value: String?
        @Named("Parameter40.Name")
        public var parameter40Name: String?
        @Named("Parameter40.Value")
        public var parameter40Value: String?
        @Named("Parameter41.Name")
        public var parameter41Name: String?
        @Named("Parameter41.Value")
        public var parameter41Value: String?
        @Named("Parameter42.Name")
        public var parameter42Name: String?
        @Named("Parameter42.Value")
        public var parameter42Value: String?
        @Named("Parameter43.Name")
        public var parameter43Name: String?
        @Named("Parameter43.Value")
        public var parameter43Value: String?
        @Named("Parameter44.Name")
        public var parameter44Name: String?
        @Named("Parameter44.Value")
        public var parameter44Value: String?
        @Named("Parameter45.Name")
        public var parameter45Name: String?
        @Named("Parameter45.Value")
        public var parameter45Value: String?
        @Named("Parameter46.Name")
        public var parameter46Name: String?
        @Named("Parameter46.Value")
        public var parameter46Value: String?
        @Named("Parameter47.Name")
        public var parameter47Name: String?
        @Named("Parameter47.Value")
        public var parameter47Value: String?
        @Named("Parameter48.Name")
        public var parameter48Name: String?
        @Named("Parameter48.Value")
        public var parameter48Value: String?
        @Named("Parameter49.Name")
        public var parameter49Name: String?
        @Named("Parameter49.Value")
        public var parameter49Value: String?
        @Named("Parameter50.Name")
        public var parameter50Name: String?
        @Named("Parameter50.Value")
        public var parameter50Value: String?
        @Named("Parameter51.Name")
        public var parameter51Name: String?
        @Named("Parameter51.Value")
        public var parameter51Value: String?
        @Named("Parameter52.Name")
        public var parameter52Name: String?
        @Named("Parameter52.Value")
        public var parameter52Value: String?
        @Named("Parameter53.Name")
        public var parameter53Name: String?
        @Named("Parameter53.Value")
        public var parameter53Value: String?
        @Named("Parameter54.Name")
        public var parameter54Name: String?
        @Named("Parameter54.Value")
        public var parameter54Value: String?
        @Named("Parameter55.Name")
        public var parameter55Name: String?
        @Named("Parameter55.Value")
        public var parameter55Value: String?
        @Named("Parameter56.Name")
        public var parameter56Name: String?
        @Named("Parameter56.Value")
        public var parameter56Value: String?
        @Named("Parameter57.Name")
        public var parameter57Name: String?
        @Named("Parameter57.Value")
        public var parameter57Value: String?
        @Named("Parameter58.Name")
        public var parameter58Name: String?
        @Named("Parameter58.Value")
        public var parameter58Value: String?
        @Named("Parameter59.Name")
        public var parameter59Name: String?
        @Named("Parameter59.Value")
        public var parameter59Value: String?
        @Named("Parameter60.Name")
        public var parameter60Name: String?
        @Named("Parameter60.Value")
        public var parameter60Value: String?
        @Named("Parameter61.Name")
        public var parameter61Name: String?
        @Named("Parameter61.Value")
        public var parameter61Value: String?
        @Named("Parameter62.Name")
        public var parameter62Name: String?
        @Named("Parameter62.Value")
        public var parameter62Value: String?
        @Named("Parameter63.Name")
        public var parameter63Name: String?
        @Named("Parameter63.Value")
        public var parameter63Value: String?
        @Named("Parameter64.Name")
        public var parameter64Name: String?
        @Named("Parameter64.Value")
        public var parameter64Value: String?
        @Named("Parameter65.Name")
        public var parameter65Name: String?
        @Named("Parameter65.Value")
        public var parameter65Value: String?
        @Named("Parameter66.Name")
        public var parameter66Name: String?
        @Named("Parameter66.Value")
        public var parameter66Value: String?
        @Named("Parameter67.Name")
        public var parameter67Name: String?
        @Named("Parameter67.Value")
        public var parameter67Value: String?
        @Named("Parameter68.Name")
        public var parameter68Name: String?
        @Named("Parameter68.Value")
        public var parameter68Value: String?
        @Named("Parameter69.Name")
        public var parameter69Name: String?
        @Named("Parameter69.Value")
        public var parameter69Value: String?
        @Named("Parameter70.Name")
        public var parameter70Name: String?
        @Named("Parameter70.Value")
        public var parameter70Value: String?
        @Named("Parameter71.Name")
        public var parameter71Name: String?
        @Named("Parameter71.Value")
        public var parameter71Value: String?
        @Named("Parameter72.Name")
        public var parameter72Name: String?
        @Named("Parameter72.Value")
        public var parameter72Value: String?
        @Named("Parameter73.Name")
        public var parameter73Name: String?
        @Named("Parameter73.Value")
        public var parameter73Value: String?
        @Named("Parameter74.Name")
        public var parameter74Name: String?
        @Named("Parameter74.Value")
        public var parameter74Value: String?
        @Named("Parameter75.Name")
        public var parameter75Name: String?
        @Named("Parameter75.Value")
        public var parameter75Value: String?
        @Named("Parameter76.Name")
        public var parameter76Name: String?
        @Named("Parameter76.Value")
        public var parameter76Value: String?
        @Named("Parameter77.Name")
        public var parameter77Name: String?
        @Named("Parameter77.Value")
        public var parameter77Value: String?
        @Named("Parameter78.Name")
        public var parameter78Name: String?
        @Named("Parameter78.Value")
        public var parameter78Value: String?
        @Named("Parameter79.Name")
        public var parameter79Name: String?
        @Named("Parameter79.Value")
        public var parameter79Value: String?
        @Named("Parameter80.Name")
        public var parameter80Name: String?
        @Named("Parameter80.Value")
        public var parameter80Value: String?
        @Named("Parameter81.Name")
        public var parameter81Name: String?
        @Named("Parameter81.Value")
        public var parameter81Value: String?
        @Named("Parameter82.Name")
        public var parameter82Name: String?
        @Named("Parameter82.Value")
        public var parameter82Value: String?
        @Named("Parameter83.Name")
        public var parameter83Name: String?
        @Named("Parameter83.Value")
        public var parameter83Value: String?
        @Named("Parameter84.Name")
        public var parameter84Name: String?
        @Named("Parameter84.Value")
        public var parameter84Value: String?
        @Named("Parameter85.Name")
        public var parameter85Name: String?
        @Named("Parameter85.Value")
        public var parameter85Value: String?
        @Named("Parameter86.Name")
        public var parameter86Name: String?
        @Named("Parameter86.Value")
        public var parameter86Value: String?
        @Named("Parameter87.Name")
        public var parameter87Name: String?
        @Named("Parameter87.Value")
        public var parameter87Value: String?
        @Named("Parameter88.Name")
        public var parameter88Name: String?
        @Named("Parameter88.Value")
        public var parameter88Value: String?
        @Named("Parameter89.Name")
        public var parameter89Name: String?
        @Named("Parameter89.Value")
        public var parameter89Value: String?
        @Named("Parameter90.Name")
        public var parameter90Name: String?
        @Named("Parameter90.Value")
        public var parameter90Value: String?
        @Named("Parameter91.Name")
        public var parameter91Name: String?
        @Named("Parameter91.Value")
        public var parameter91Value: String?
        @Named("Parameter92.Name")
        public var parameter92Name: String?
        @Named("Parameter92.Value")
        public var parameter92Value: String?
        @Named("Parameter93.Name")
        public var parameter93Name: String?
        @Named("Parameter93.Value")
        public var parameter93Value: String?
        @Named("Parameter94.Name")
        public var parameter94Name: String?
        @Named("Parameter94.Value")
        public var parameter94Value: String?
        @Named("Parameter95.Name")
        public var parameter95Name: String?
        @Named("Parameter95.Value")
        public var parameter95Value: String?
        @Named("Parameter96.Name")
        public var parameter96Name: String?
        @Named("Parameter96.Value")
        public var parameter96Value: String?
        @Named("Parameter97.Name")
        public var parameter97Name: String?
        @Named("Parameter97.Value")
        public var parameter97Value: String?
        @Named("Parameter98.Name")
        public var parameter98Name: String?
        @Named("Parameter98.Value")
        public var parameter98Value: String?
        @Named("Parameter99.Name")
        public var parameter99Name: String?
        @Named("Parameter99.Value")
        public var parameter99Value: String?

        @inline(never)
        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            name: String? = nil,
            track: TwilioContracts1.Accounts.Calls.Streams.Request.Create.Track? = nil,
            statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            statusCallbackMethod: TwilioContracts1.Accounts.Calls.Streams.Request.Create.StatusCallbackMethod? = nil,
            parameter1Name: String? = nil,
            parameter1Value: String? = nil,
            parameter2Name: String? = nil,
            parameter2Value: String? = nil,
            parameter3Name: String? = nil,
            parameter3Value: String? = nil,
            parameter4Name: String? = nil,
            parameter4Value: String? = nil,
            parameter5Name: String? = nil,
            parameter5Value: String? = nil,
            parameter6Name: String? = nil,
            parameter6Value: String? = nil,
            parameter7Name: String? = nil,
            parameter7Value: String? = nil,
            parameter8Name: String? = nil,
            parameter8Value: String? = nil,
            parameter9Name: String? = nil,
            parameter9Value: String? = nil,
            parameter10Name: String? = nil,
            parameter10Value: String? = nil,
            parameter11Name: String? = nil,
            parameter11Value: String? = nil,
            parameter12Name: String? = nil,
            parameter12Value: String? = nil,
            parameter13Name: String? = nil,
            parameter13Value: String? = nil,
            parameter14Name: String? = nil,
            parameter14Value: String? = nil,
            parameter15Name: String? = nil,
            parameter15Value: String? = nil,
            parameter16Name: String? = nil,
            parameter16Value: String? = nil,
            parameter17Name: String? = nil,
            parameter17Value: String? = nil,
            parameter18Name: String? = nil,
            parameter18Value: String? = nil,
            parameter19Name: String? = nil,
            parameter19Value: String? = nil,
            parameter20Name: String? = nil,
            parameter20Value: String? = nil,
            parameter21Name: String? = nil,
            parameter21Value: String? = nil,
            parameter22Name: String? = nil,
            parameter22Value: String? = nil,
            parameter23Name: String? = nil,
            parameter23Value: String? = nil,
            parameter24Name: String? = nil,
            parameter24Value: String? = nil,
            parameter25Name: String? = nil,
            parameter25Value: String? = nil,
            parameter26Name: String? = nil,
            parameter26Value: String? = nil,
            parameter27Name: String? = nil,
            parameter27Value: String? = nil,
            parameter28Name: String? = nil,
            parameter28Value: String? = nil,
            parameter29Name: String? = nil,
            parameter29Value: String? = nil,
            parameter30Name: String? = nil,
            parameter30Value: String? = nil,
            parameter31Name: String? = nil,
            parameter31Value: String? = nil,
            parameter32Name: String? = nil,
            parameter32Value: String? = nil,
            parameter33Name: String? = nil,
            parameter33Value: String? = nil,
            parameter34Name: String? = nil,
            parameter34Value: String? = nil,
            parameter35Name: String? = nil,
            parameter35Value: String? = nil,
            parameter36Name: String? = nil,
            parameter36Value: String? = nil,
            parameter37Name: String? = nil,
            parameter37Value: String? = nil,
            parameter38Name: String? = nil,
            parameter38Value: String? = nil,
            parameter39Name: String? = nil,
            parameter39Value: String? = nil,
            parameter40Name: String? = nil,
            parameter40Value: String? = nil,
            parameter41Name: String? = nil,
            parameter41Value: String? = nil,
            parameter42Name: String? = nil,
            parameter42Value: String? = nil,
            parameter43Name: String? = nil,
            parameter43Value: String? = nil,
            parameter44Name: String? = nil,
            parameter44Value: String? = nil,
            parameter45Name: String? = nil,
            parameter45Value: String? = nil,
            parameter46Name: String? = nil,
            parameter46Value: String? = nil,
            parameter47Name: String? = nil,
            parameter47Value: String? = nil,
            parameter48Name: String? = nil,
            parameter48Value: String? = nil,
            parameter49Name: String? = nil,
            parameter49Value: String? = nil,
            parameter50Name: String? = nil,
            parameter50Value: String? = nil,
            parameter51Name: String? = nil,
            parameter51Value: String? = nil,
            parameter52Name: String? = nil,
            parameter52Value: String? = nil,
            parameter53Name: String? = nil,
            parameter53Value: String? = nil,
            parameter54Name: String? = nil,
            parameter54Value: String? = nil,
            parameter55Name: String? = nil,
            parameter55Value: String? = nil,
            parameter56Name: String? = nil,
            parameter56Value: String? = nil,
            parameter57Name: String? = nil,
            parameter57Value: String? = nil,
            parameter58Name: String? = nil,
            parameter58Value: String? = nil,
            parameter59Name: String? = nil,
            parameter59Value: String? = nil,
            parameter60Name: String? = nil,
            parameter60Value: String? = nil,
            parameter61Name: String? = nil,
            parameter61Value: String? = nil,
            parameter62Name: String? = nil,
            parameter62Value: String? = nil,
            parameter63Name: String? = nil,
            parameter63Value: String? = nil,
            parameter64Name: String? = nil,
            parameter64Value: String? = nil,
            parameter65Name: String? = nil,
            parameter65Value: String? = nil,
            parameter66Name: String? = nil,
            parameter66Value: String? = nil,
            parameter67Name: String? = nil,
            parameter67Value: String? = nil,
            parameter68Name: String? = nil,
            parameter68Value: String? = nil,
            parameter69Name: String? = nil,
            parameter69Value: String? = nil,
            parameter70Name: String? = nil,
            parameter70Value: String? = nil,
            parameter71Name: String? = nil,
            parameter71Value: String? = nil,
            parameter72Name: String? = nil,
            parameter72Value: String? = nil,
            parameter73Name: String? = nil,
            parameter73Value: String? = nil,
            parameter74Name: String? = nil,
            parameter74Value: String? = nil,
            parameter75Name: String? = nil,
            parameter75Value: String? = nil,
            parameter76Name: String? = nil,
            parameter76Value: String? = nil,
            parameter77Name: String? = nil,
            parameter77Value: String? = nil,
            parameter78Name: String? = nil,
            parameter78Value: String? = nil,
            parameter79Name: String? = nil,
            parameter79Value: String? = nil,
            parameter80Name: String? = nil,
            parameter80Value: String? = nil,
            parameter81Name: String? = nil,
            parameter81Value: String? = nil,
            parameter82Name: String? = nil,
            parameter82Value: String? = nil,
            parameter83Name: String? = nil,
            parameter83Value: String? = nil,
            parameter84Name: String? = nil,
            parameter84Value: String? = nil,
            parameter85Name: String? = nil,
            parameter85Value: String? = nil,
            parameter86Name: String? = nil,
            parameter86Value: String? = nil,
            parameter87Name: String? = nil,
            parameter87Value: String? = nil,
            parameter88Name: String? = nil,
            parameter88Value: String? = nil,
            parameter89Name: String? = nil,
            parameter89Value: String? = nil,
            parameter90Name: String? = nil,
            parameter90Value: String? = nil,
            parameter91Name: String? = nil,
            parameter91Value: String? = nil,
            parameter92Name: String? = nil,
            parameter92Value: String? = nil,
            parameter93Name: String? = nil,
            parameter93Value: String? = nil,
            parameter94Name: String? = nil,
            parameter94Value: String? = nil,
            parameter95Name: String? = nil,
            parameter95Value: String? = nil,
            parameter96Name: String? = nil,
            parameter96Value: String? = nil,
            parameter97Name: String? = nil,
            parameter97Value: String? = nil,
            parameter98Name: String? = nil,
            parameter98Value: String? = nil,
            parameter99Name: String? = nil,
            parameter99Value: String? = nil
        ) {
            self.url = url
            self.name = name
            self.track = track
            self.statusCallback = statusCallback
            self.statusCallbackMethod = statusCallbackMethod
            self.parameter1Name = parameter1Name
            self.parameter1Value = parameter1Value
            self.parameter2Name = parameter2Name
            self.parameter2Value = parameter2Value
            self.parameter3Name = parameter3Name
            self.parameter3Value = parameter3Value
            self.parameter4Name = parameter4Name
            self.parameter4Value = parameter4Value
            self.parameter5Name = parameter5Name
            self.parameter5Value = parameter5Value
            self.parameter6Name = parameter6Name
            self.parameter6Value = parameter6Value
            self.parameter7Name = parameter7Name
            self.parameter7Value = parameter7Value
            self.parameter8Name = parameter8Name
            self.parameter8Value = parameter8Value
            self.parameter9Name = parameter9Name
            self.parameter9Value = parameter9Value
            self.parameter10Name = parameter10Name
            self.parameter10Value = parameter10Value
            self.parameter11Name = parameter11Name
            self.parameter11Value = parameter11Value
            self.parameter12Name = parameter12Name
            self.parameter12Value = parameter12Value
            self.parameter13Name = parameter13Name
            self.parameter13Value = parameter13Value
            self.parameter14Name = parameter14Name
            self.parameter14Value = parameter14Value
            self.parameter15Name = parameter15Name
            self.parameter15Value = parameter15Value
            self.parameter16Name = parameter16Name
            self.parameter16Value = parameter16Value
            self.parameter17Name = parameter17Name
            self.parameter17Value = parameter17Value
            self.parameter18Name = parameter18Name
            self.parameter18Value = parameter18Value
            self.parameter19Name = parameter19Name
            self.parameter19Value = parameter19Value
            self.parameter20Name = parameter20Name
            self.parameter20Value = parameter20Value
            self.parameter21Name = parameter21Name
            self.parameter21Value = parameter21Value
            self.parameter22Name = parameter22Name
            self.parameter22Value = parameter22Value
            self.parameter23Name = parameter23Name
            self.parameter23Value = parameter23Value
            self.parameter24Name = parameter24Name
            self.parameter24Value = parameter24Value
            self.parameter25Name = parameter25Name
            self.parameter25Value = parameter25Value
            self.parameter26Name = parameter26Name
            self.parameter26Value = parameter26Value
            self.parameter27Name = parameter27Name
            self.parameter27Value = parameter27Value
            self.parameter28Name = parameter28Name
            self.parameter28Value = parameter28Value
            self.parameter29Name = parameter29Name
            self.parameter29Value = parameter29Value
            self.parameter30Name = parameter30Name
            self.parameter30Value = parameter30Value
            self.parameter31Name = parameter31Name
            self.parameter31Value = parameter31Value
            self.parameter32Name = parameter32Name
            self.parameter32Value = parameter32Value
            self.parameter33Name = parameter33Name
            self.parameter33Value = parameter33Value
            self.parameter34Name = parameter34Name
            self.parameter34Value = parameter34Value
            self.parameter35Name = parameter35Name
            self.parameter35Value = parameter35Value
            self.parameter36Name = parameter36Name
            self.parameter36Value = parameter36Value
            self.parameter37Name = parameter37Name
            self.parameter37Value = parameter37Value
            self.parameter38Name = parameter38Name
            self.parameter38Value = parameter38Value
            self.parameter39Name = parameter39Name
            self.parameter39Value = parameter39Value
            self.parameter40Name = parameter40Name
            self.parameter40Value = parameter40Value
            self.parameter41Name = parameter41Name
            self.parameter41Value = parameter41Value
            self.parameter42Name = parameter42Name
            self.parameter42Value = parameter42Value
            self.parameter43Name = parameter43Name
            self.parameter43Value = parameter43Value
            self.parameter44Name = parameter44Name
            self.parameter44Value = parameter44Value
            self.parameter45Name = parameter45Name
            self.parameter45Value = parameter45Value
            self.parameter46Name = parameter46Name
            self.parameter46Value = parameter46Value
            self.parameter47Name = parameter47Name
            self.parameter47Value = parameter47Value
            self.parameter48Name = parameter48Name
            self.parameter48Value = parameter48Value
            self.parameter49Name = parameter49Name
            self.parameter49Value = parameter49Value
            self.parameter50Name = parameter50Name
            self.parameter50Value = parameter50Value
            self.parameter51Name = parameter51Name
            self.parameter51Value = parameter51Value
            self.parameter52Name = parameter52Name
            self.parameter52Value = parameter52Value
            self.parameter53Name = parameter53Name
            self.parameter53Value = parameter53Value
            self.parameter54Name = parameter54Name
            self.parameter54Value = parameter54Value
            self.parameter55Name = parameter55Name
            self.parameter55Value = parameter55Value
            self.parameter56Name = parameter56Name
            self.parameter56Value = parameter56Value
            self.parameter57Name = parameter57Name
            self.parameter57Value = parameter57Value
            self.parameter58Name = parameter58Name
            self.parameter58Value = parameter58Value
            self.parameter59Name = parameter59Name
            self.parameter59Value = parameter59Value
            self.parameter60Name = parameter60Name
            self.parameter60Value = parameter60Value
            self.parameter61Name = parameter61Name
            self.parameter61Value = parameter61Value
            self.parameter62Name = parameter62Name
            self.parameter62Value = parameter62Value
            self.parameter63Name = parameter63Name
            self.parameter63Value = parameter63Value
            self.parameter64Name = parameter64Name
            self.parameter64Value = parameter64Value
            self.parameter65Name = parameter65Name
            self.parameter65Value = parameter65Value
            self.parameter66Name = parameter66Name
            self.parameter66Value = parameter66Value
            self.parameter67Name = parameter67Name
            self.parameter67Value = parameter67Value
            self.parameter68Name = parameter68Name
            self.parameter68Value = parameter68Value
            self.parameter69Name = parameter69Name
            self.parameter69Value = parameter69Value
            self.parameter70Name = parameter70Name
            self.parameter70Value = parameter70Value
            self.parameter71Name = parameter71Name
            self.parameter71Value = parameter71Value
            self.parameter72Name = parameter72Name
            self.parameter72Value = parameter72Value
            self.parameter73Name = parameter73Name
            self.parameter73Value = parameter73Value
            self.parameter74Name = parameter74Name
            self.parameter74Value = parameter74Value
            self.parameter75Name = parameter75Name
            self.parameter75Value = parameter75Value
            self.parameter76Name = parameter76Name
            self.parameter76Value = parameter76Value
            self.parameter77Name = parameter77Name
            self.parameter77Value = parameter77Value
            self.parameter78Name = parameter78Name
            self.parameter78Value = parameter78Value
            self.parameter79Name = parameter79Name
            self.parameter79Value = parameter79Value
            self.parameter80Name = parameter80Name
            self.parameter80Value = parameter80Value
            self.parameter81Name = parameter81Name
            self.parameter81Value = parameter81Value
            self.parameter82Name = parameter82Name
            self.parameter82Value = parameter82Value
            self.parameter83Name = parameter83Name
            self.parameter83Value = parameter83Value
            self.parameter84Name = parameter84Name
            self.parameter84Value = parameter84Value
            self.parameter85Name = parameter85Name
            self.parameter85Value = parameter85Value
            self.parameter86Name = parameter86Name
            self.parameter86Value = parameter86Value
            self.parameter87Name = parameter87Name
            self.parameter87Value = parameter87Value
            self.parameter88Name = parameter88Name
            self.parameter88Value = parameter88Value
            self.parameter89Name = parameter89Name
            self.parameter89Value = parameter89Value
            self.parameter90Name = parameter90Name
            self.parameter90Value = parameter90Value
            self.parameter91Name = parameter91Name
            self.parameter91Value = parameter91Value
            self.parameter92Name = parameter92Name
            self.parameter92Value = parameter92Value
            self.parameter93Name = parameter93Name
            self.parameter93Value = parameter93Value
            self.parameter94Name = parameter94Name
            self.parameter94Value = parameter94Value
            self.parameter95Name = parameter95Name
            self.parameter95Value = parameter95Value
            self.parameter96Name = parameter96Name
            self.parameter96Value = parameter96Value
            self.parameter97Name = parameter97Name
            self.parameter97Value = parameter97Value
            self.parameter98Name = parameter98Name
            self.parameter98Value = parameter98Value
            self.parameter99Name = parameter99Name
            self.parameter99Value = parameter99Value
        }
    }
}

extension TwilioContracts1.Accounts.Calls.Streams.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("Status")
        public let status: TwilioContracts1.Accounts.Calls.Streams.Request.Update.Status

        public init() {
            self.status = .stopped
        }

        private init(status: TwilioContracts1.Accounts.Calls.Streams.Request.Update.Status) {
            self.status = status
        }
    }
}

extension TwilioContracts1.Accounts.Calls.Streams.Request.Create.Track {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.Calls.Streams.Request.Create.StatusCallbackMethod {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.Calls.Streams.Request.Create {
    public enum Track: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundTrack = "inbound_track"
        case outboundTrack = "outbound_track"
        case bothTracks = "both_tracks"
    }
}

extension TwilioContracts1.Accounts.Calls.Streams.Request.Create {
    public enum StatusCallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts1.Accounts.Calls.Streams.Request.Update.Status {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.Calls.Streams.Request.Update {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case stopped
    }
}
