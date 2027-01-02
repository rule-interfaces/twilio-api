One product for each address of Twilio, so that a program that sends messages takes `Twilio API` alone and builds none
of the others. `Twilio API` holds the calls at `api.twilio.com`: messages, calls, recordings, numbers and usage. The
table in `Tests/Fixtures/NOTICE.md` names the address and the descriptions of every other product.

The calls of `Twilio.Organizations` take an OAuth access token (`Twilio.client(at:token:over:)`), the others an account
or an API key (`Twilio.Credentials`).
