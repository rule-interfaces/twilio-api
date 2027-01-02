# twilio-api

An unofficial interface for the Twilio API. Not affiliated with or endorsed by Twilio.

Swift types and calls for the Twilio API, written by the generator from Twilio's own descriptions.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/twilio-api", branch: "main")`
- `.product(name: "Twilio API Accounts", package: "twilio-api")`
- `.product(name: "Twilio API", package: "twilio-api")`
- `.product(name: "Twilio API Bulkexports", package: "twilio-api")`
- `.product(name: "Twilio API Chat", package: "twilio-api")`
- `.product(name: "Twilio API Content", package: "twilio-api")`
- `.product(name: "Twilio API Conversations", package: "twilio-api")`
- `.product(name: "Twilio API Events", package: "twilio-api")`
- `.product(name: "Twilio API Flex", package: "twilio-api")`
- `.product(name: "Twilio API Frontline", package: "twilio-api")`
- `.product(name: "Twilio API Organizations", package: "twilio-api")`
- `.product(name: "Twilio API IAM", package: "twilio-api")`
- `.product(name: "Twilio API Insights", package: "twilio-api")`
- `.product(name: "Twilio API Intelligence", package: "twilio-api")`
- `.product(name: "Twilio API IP Messaging", package: "twilio-api")`
- `.product(name: "Twilio API Knowledge", package: "twilio-api")`
- `.product(name: "Twilio API Lookups", package: "twilio-api")`
- `.product(name: "Twilio API Marketplace", package: "twilio-api")`
- `.product(name: "Twilio API Memory", package: "twilio-api")`
- `.product(name: "Twilio API Messaging", package: "twilio-api")`
- `.product(name: "Twilio API Monitor", package: "twilio-api")`
- `.product(name: "Twilio API Notify", package: "twilio-api")`
- `.product(name: "Twilio API Numbers", package: "twilio-api")`
- `.product(name: "Twilio API OAuth", package: "twilio-api")`
- `.product(name: "Twilio API Preview", package: "twilio-api")`
- `.product(name: "Twilio API Pricing", package: "twilio-api")`
- `.product(name: "Twilio API Proxy", package: "twilio-api")`
- `.product(name: "Twilio API Routes", package: "twilio-api")`
- `.product(name: "Twilio API Serverless", package: "twilio-api")`
- `.product(name: "Twilio API Studio", package: "twilio-api")`
- `.product(name: "Twilio API Supersim", package: "twilio-api")`
- `.product(name: "Twilio API Sync", package: "twilio-api")`
- `.product(name: "Twilio API Taskrouter", package: "twilio-api")`
- `.product(name: "Twilio API Trunking", package: "twilio-api")`
- `.product(name: "Twilio API Trusthub", package: "twilio-api")`
- `.product(name: "Twilio API Verify", package: "twilio-api")`
- `.product(name: "Twilio API Video", package: "twilio-api")`
- `.product(name: "Twilio API Voice", package: "twilio-api")`
- `.product(name: "Twilio API Webhooks", package: "twilio-api")`
- `.product(name: "Twilio API Wireless", package: "twilio-api")`
- `.product(name: "Twilio API HTTP Client", package: "twilio-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Twilio API Test Support", package: "twilio-api")`

## Start

One product for each address of Twilio, so that a program that sends messages takes `Twilio API` alone and builds none
of the others. `Twilio API` holds the calls at `api.twilio.com`: messages, calls, recordings, numbers and usage. The
table in `Tests/Fixtures/NOTICE.md` names the address and the descriptions of every other product.

The calls of `Twilio.Organizations` take an OAuth access token (`Twilio.client(at:token:over:)`), the others an account
or an API key (`Twilio.Credentials`).

## Products

- `Twilio API Accounts` (library)
- `Twilio API` (library)
- `Twilio API Bulkexports` (library)
- `Twilio API Chat` (library)
- `Twilio API Content` (library)
- `Twilio API Conversations` (library)
- `Twilio API Events` (library)
- `Twilio API Flex` (library)
- `Twilio API Frontline` (library)
- `Twilio API Organizations` (library)
- `Twilio API IAM` (library)
- `Twilio API Insights` (library)
- `Twilio API Intelligence` (library)
- `Twilio API IP Messaging` (library)
- `Twilio API Knowledge` (library)
- `Twilio API Lookups` (library)
- `Twilio API Marketplace` (library)
- `Twilio API Memory` (library)
- `Twilio API Messaging` (library)
- `Twilio API Monitor` (library)
- `Twilio API Notify` (library)
- `Twilio API Numbers` (library)
- `Twilio API OAuth` (library)
- `Twilio API Preview` (library)
- `Twilio API Pricing` (library)
- `Twilio API Proxy` (library)
- `Twilio API Routes` (library)
- `Twilio API Serverless` (library)
- `Twilio API Studio` (library)
- `Twilio API Supersim` (library)
- `Twilio API Sync` (library)
- `Twilio API Taskrouter` (library)
- `Twilio API Trunking` (library)
- `Twilio API Trusthub` (library)
- `Twilio API Verify` (library)
- `Twilio API Video` (library)
- `Twilio API Voice` (library)
- `Twilio API Webhooks` (library)
- `Twilio API Wireless` (library)
- `Twilio API HTTP Client` (library)
- `Twilio API Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `TwilioAccountsContracts.API.V1.AuthTokens.Promote`

- `create(_:)`: `POST /v1/AuthTokens/Promote`

### `TwilioAccountsContracts.API.V1.AuthTokens.Secondary`

- `create(_:)`: `POST /v1/AuthTokens/Secondary`
- `delete(_:)`: `DELETE /v1/AuthTokens/Secondary`

### `TwilioAccountsContracts.API.V1.ComplianceSignals.Check`

- `create(_:)`: `POST /v1/ComplianceSignals/Check`

### `TwilioAccountsContracts.API.V1.Consents.Bulk`

- `create(_:)`: `POST /v1/Consents/Bulk`

### `TwilioAccountsContracts.API.V1.Contacts.Bulk`

- `create(_:)`: `POST /v1/Contacts/Bulk`

### `TwilioAccountsContracts.API.V1.Credentials.AWS`

- `list(_:)`: `GET /v1/Credentials/AWS`
- `create(_:)`: `POST /v1/Credentials/AWS`
- `get(sid:)`: `GET /v1/Credentials/AWS/{sid}`
- `update(sid:_:)`: `POST /v1/Credentials/AWS/{sid}`
- `delete(sid:)`: `DELETE /v1/Credentials/AWS/{sid}`

### `TwilioAccountsContracts.API.V1.Credentials.PublicKeys`

- `list(_:)`: `GET /v1/Credentials/PublicKeys`
- `create(_:)`: `POST /v1/Credentials/PublicKeys`
- `get(sid:)`: `GET /v1/Credentials/PublicKeys/{sid}`
- `update(sid:_:)`: `POST /v1/Credentials/PublicKeys/{sid}`
- `delete(sid:)`: `DELETE /v1/Credentials/PublicKeys/{sid}`

### `TwilioAccountsContracts.API.V1.Messaging.GeoPermissions`

- `get(_:)`: `GET /v1/Messaging/GeoPermissions`
- `update(_:)`: `PATCH /v1/Messaging/GeoPermissions`

### `TwilioAccountsContracts.API.V1.Messaging.GeoPermissions.Inheritance`

- `get()`: `GET /v1/Messaging/GeoPermissions/Inheritance`
- `update(_:)`: `PUT /v1/Messaging/GeoPermissions/Inheritance`

### `TwilioAccountsContracts.API.V1.Messaging.SmsPumpingProtection`

- `get()`: `GET /v1/Messaging/SmsPumpingProtection`
- `update(_:)`: `POST /v1/Messaging/SmsPumpingProtection`

### `TwilioAccountsContracts.API.V1.SafeList.Numbers`

- `get(_:)`: `GET /v1/SafeList/Numbers`
- `create(_:)`: `POST /v1/SafeList/Numbers`
- `delete(_:)`: `DELETE /v1/SafeList/Numbers`

### `TwilioBulkexportsContracts.API.V1.Exports`

- `get(resourceType:)`: `GET /v1/Exports/{resourceType}`

### `TwilioBulkexportsContracts.API.V1.Exports.Configuration`

- `get(resourceType:)`: `GET /v1/Exports/{resourceType}/Configuration`
- `update(resourceType:_:)`: `POST /v1/Exports/{resourceType}/Configuration`

### `TwilioBulkexportsContracts.API.V1.Exports.Days`

- `get(resourceType:day:)`: `GET /v1/Exports/{resourceType}/Days/{day}`
- `list(resourceType:_:)`: `GET /v1/Exports/{resourceType}/Days`

### `TwilioBulkexportsContracts.API.V1.Exports.Jobs`

- `list(resourceType:_:)`: `GET /v1/Exports/{resourceType}/Jobs`
- `create(resourceType:_:)`: `POST /v1/Exports/{resourceType}/Jobs`
- `get(jobSid:)`: `GET /v1/Exports/Jobs/{jobSid}`
- `delete(jobSid:)`: `DELETE /v1/Exports/Jobs/{jobSid}`

### `TwilioChatContracts.API.V1.Credentials`

- `list(_:)`: `GET /v1/Credentials`
- `create(_:)`: `POST /v1/Credentials`
- `get(sid:)`: `GET /v1/Credentials/{sid}`
- `update(sid:_:)`: `POST /v1/Credentials/{sid}`
- `delete(sid:)`: `DELETE /v1/Credentials/{sid}`

### `TwilioChatContracts.API.V1.Services`

- `list(_:)`: `GET /v1/Services`
- `create(_:)`: `POST /v1/Services`
- `get(serviceSid:)`: `GET /v1/Services/{serviceSid}`
- `update(serviceSid:_:)`: `POST /v1/Services/{serviceSid}`
- `delete(serviceSid:)`: `DELETE /v1/Services/{serviceSid}`

### `TwilioChatContracts.API.V1.Services.Channels`

- `list(serviceSid:_:)`: `GET /v1/Services/{serviceSid}/Channels`
- `create(serviceSid:_:)`: `POST /v1/Services/{serviceSid}/Channels`
- `get(serviceSid:channelSid:)`: `GET /v1/Services/{serviceSid}/Channels/{channelSid}`
- `update(serviceSid:channelSid:_:)`: `POST /v1/Services/{serviceSid}/Channels/{channelSid}`
- `delete(serviceSid:channelSid:)`: `DELETE /v1/Services/{serviceSid}/Channels/{channelSid}`

### `TwilioChatContracts.API.V1.Services.Channels.Invites`

- `get(serviceSid:channelSid:sid:)`: `GET /v1/Services/{serviceSid}/Channels/{channelSid}/Invites/{sid}`
- `delete(serviceSid:channelSid:sid:)`: `DELETE /v1/Services/{serviceSid}/Channels/{channelSid}/Invites/{sid}`
- `list(serviceSid:channelSid:_:)`: `GET /v1/Services/{serviceSid}/Channels/{channelSid}/Invites`
- `create(serviceSid:channelSid:_:)`: `POST /v1/Services/{serviceSid}/Channels/{channelSid}/Invites`

### `TwilioChatContracts.API.V1.Services.Channels.Members`

- `get(serviceSid:channelSid:sid:)`: `GET /v1/Services/{serviceSid}/Channels/{channelSid}/Members/{sid}`
- `update(serviceSid:channelSid:sid:_:)`: `POST /v1/Services/{serviceSid}/Channels/{channelSid}/Members/{sid}`
- `delete(serviceSid:channelSid:sid:)`: `DELETE /v1/Services/{serviceSid}/Channels/{channelSid}/Members/{sid}`
- `list(serviceSid:channelSid:_:)`: `GET /v1/Services/{serviceSid}/Channels/{channelSid}/Members`
- `create(serviceSid:channelSid:_:)`: `POST /v1/Services/{serviceSid}/Channels/{channelSid}/Members`

### `TwilioChatContracts.API.V1.Services.Channels.Messages`

- `get(serviceSid:channelSid:sid:)`: `GET /v1/Services/{serviceSid}/Channels/{channelSid}/Messages/{sid}`
- `update(serviceSid:channelSid:sid:_:)`: `POST /v1/Services/{serviceSid}/Channels/{channelSid}/Messages/{sid}`
- `delete(serviceSid:channelSid:sid:)`: `DELETE /v1/Services/{serviceSid}/Channels/{channelSid}/Messages/{sid}`
- `list(serviceSid:channelSid:_:)`: `GET /v1/Services/{serviceSid}/Channels/{channelSid}/Messages`
- `create(serviceSid:channelSid:_:)`: `POST /v1/Services/{serviceSid}/Channels/{channelSid}/Messages`

### `TwilioChatContracts.API.V1.Services.Roles`

- `get(serviceSid:sid:)`: `GET /v1/Services/{serviceSid}/Roles/{sid}`
- `update(serviceSid:sid:_:)`: `POST /v1/Services/{serviceSid}/Roles/{sid}`
- `delete(serviceSid:sid:)`: `DELETE /v1/Services/{serviceSid}/Roles/{sid}`
- `list(serviceSid:_:)`: `GET /v1/Services/{serviceSid}/Roles`
- `create(serviceSid:_:)`: `POST /v1/Services/{serviceSid}/Roles`

### `TwilioChatContracts.API.V1.Services.Users`

- `list(serviceSid:_:)`: `GET /v1/Services/{serviceSid}/Users`
- `create(serviceSid:_:)`: `POST /v1/Services/{serviceSid}/Users`
- `get(serviceSid:userSid:)`: `GET /v1/Services/{serviceSid}/Users/{userSid}`
- `update(serviceSid:userSid:_:)`: `POST /v1/Services/{serviceSid}/Users/{userSid}`
- `delete(serviceSid:userSid:)`: `DELETE /v1/Services/{serviceSid}/Users/{userSid}`

### `TwilioChatContracts.API.V1.Services.Users.Channels`

- `list(serviceSid:userSid:_:)`: `GET /v1/Services/{serviceSid}/Users/{userSid}/Channels`

### `TwilioChatContracts.API.V2.Credentials`

- `list(_:)`: `GET /v2/Credentials`
- `create(_:)`: `POST /v2/Credentials`
- `get(sid:)`: `GET /v2/Credentials/{sid}`
- `update(sid:_:)`: `POST /v2/Credentials/{sid}`
- `delete(sid:)`: `DELETE /v2/Credentials/{sid}`

### `TwilioChatContracts.API.V2.Services`

- `list(_:)`: `GET /v2/Services`
- `create(_:)`: `POST /v2/Services`
- `get(serviceSid:)`: `GET /v2/Services/{serviceSid}`
- `update(serviceSid:_:)`: `POST /v2/Services/{serviceSid}`
- `delete(serviceSid:)`: `DELETE /v2/Services/{serviceSid}`

### `TwilioChatContracts.API.V2.Services.Bindings`

- `list(serviceSid:_:)`: `GET /v2/Services/{serviceSid}/Bindings`
- `get(serviceSid:sid:)`: `GET /v2/Services/{serviceSid}/Bindings/{sid}`
- `delete(serviceSid:sid:)`: `DELETE /v2/Services/{serviceSid}/Bindings/{sid}`

### `TwilioChatContracts.API.V2.Services.Channels`

- `list(serviceSid:_:)`: `GET /v2/Services/{serviceSid}/Channels`
- `create(serviceSid:_:_:)`: `POST /v2/Services/{serviceSid}/Channels`
- `get(serviceSid:channelSid:)`: `GET /v2/Services/{serviceSid}/Channels/{channelSid}`
- `update(serviceSid:channelSid:_:_:)`: `POST /v2/Services/{serviceSid}/Channels/{channelSid}`
- `delete(serviceSid:channelSid:_:)`: `DELETE /v2/Services/{serviceSid}/Channels/{channelSid}`

### `TwilioChatContracts.API.V2.Services.Channels.Invites`

- `get(serviceSid:channelSid:sid:)`: `GET /v2/Services/{serviceSid}/Channels/{channelSid}/Invites/{sid}`
- `delete(serviceSid:channelSid:sid:)`: `DELETE /v2/Services/{serviceSid}/Channels/{channelSid}/Invites/{sid}`
- `list(serviceSid:channelSid:_:)`: `GET /v2/Services/{serviceSid}/Channels/{channelSid}/Invites`
- `create(serviceSid:channelSid:_:)`: `POST /v2/Services/{serviceSid}/Channels/{channelSid}/Invites`

### `TwilioChatContracts.API.V2.Services.Channels.Members`

- `get(serviceSid:channelSid:sid:)`: `GET /v2/Services/{serviceSid}/Channels/{channelSid}/Members/{sid}`
- `update(serviceSid:channelSid:sid:_:_:)`: `POST /v2/Services/{serviceSid}/Channels/{channelSid}/Members/{sid}`
- `delete(serviceSid:channelSid:sid:_:)`: `DELETE /v2/Services/{serviceSid}/Channels/{channelSid}/Members/{sid}`
- `list(serviceSid:channelSid:_:)`: `GET /v2/Services/{serviceSid}/Channels/{channelSid}/Members`
- `create(serviceSid:channelSid:_:_:)`: `POST /v2/Services/{serviceSid}/Channels/{channelSid}/Members`

### `TwilioChatContracts.API.V2.Services.Channels.Messages`

- `get(serviceSid:channelSid:sid:)`: `GET /v2/Services/{serviceSid}/Channels/{channelSid}/Messages/{sid}`
- `update(serviceSid:channelSid:sid:_:_:)`: `POST /v2/Services/{serviceSid}/Channels/{channelSid}/Messages/{sid}`
- `delete(serviceSid:channelSid:sid:_:)`: `DELETE /v2/Services/{serviceSid}/Channels/{channelSid}/Messages/{sid}`
- `list(serviceSid:channelSid:_:)`: `GET /v2/Services/{serviceSid}/Channels/{channelSid}/Messages`
- `create(serviceSid:channelSid:_:_:)`: `POST /v2/Services/{serviceSid}/Channels/{channelSid}/Messages`

### `TwilioChatContracts.API.V2.Services.Channels.Webhooks`

- `list(serviceSid:channelSid:_:)`: `GET /v2/Services/{serviceSid}/Channels/{channelSid}/Webhooks`
- `create(serviceSid:channelSid:_:)`: `POST /v2/Services/{serviceSid}/Channels/{channelSid}/Webhooks`
- `get(serviceSid:channelSid:sid:)`: `GET /v2/Services/{serviceSid}/Channels/{channelSid}/Webhooks/{sid}`
- `update(serviceSid:channelSid:sid:_:)`: `POST /v2/Services/{serviceSid}/Channels/{channelSid}/Webhooks/{sid}`
- `delete(serviceSid:channelSid:sid:)`: `DELETE /v2/Services/{serviceSid}/Channels/{channelSid}/Webhooks/{sid}`

### `TwilioChatContracts.API.V2.Services.Roles`

- `get(serviceSid:sid:)`: `GET /v2/Services/{serviceSid}/Roles/{sid}`
- `update(serviceSid:sid:_:)`: `POST /v2/Services/{serviceSid}/Roles/{sid}`
- `delete(serviceSid:sid:)`: `DELETE /v2/Services/{serviceSid}/Roles/{sid}`
- `list(serviceSid:_:)`: `GET /v2/Services/{serviceSid}/Roles`
- `create(serviceSid:_:)`: `POST /v2/Services/{serviceSid}/Roles`

### `TwilioChatContracts.API.V2.Services.Users`

- `list(serviceSid:_:)`: `GET /v2/Services/{serviceSid}/Users`
- `create(serviceSid:_:_:)`: `POST /v2/Services/{serviceSid}/Users`
- `get(serviceSid:userSid:)`: `GET /v2/Services/{serviceSid}/Users/{userSid}`
- `update(serviceSid:userSid:_:_:)`: `POST /v2/Services/{serviceSid}/Users/{userSid}`
- `delete(serviceSid:userSid:)`: `DELETE /v2/Services/{serviceSid}/Users/{userSid}`

### `TwilioChatContracts.API.V2.Services.Users.Bindings`

- `list(serviceSid:userSid:_:)`: `GET /v2/Services/{serviceSid}/Users/{userSid}/Bindings`
- `get(serviceSid:userSid:sid:)`: `GET /v2/Services/{serviceSid}/Users/{userSid}/Bindings/{sid}`
- `delete(serviceSid:userSid:sid:)`: `DELETE /v2/Services/{serviceSid}/Users/{userSid}/Bindings/{sid}`

### `TwilioChatContracts.API.V2.Services.Users.Channels`

- `list(serviceSid:userSid:_:)`: `GET /v2/Services/{serviceSid}/Users/{userSid}/Channels`
- `get(serviceSid:userSid:channelSid:)`: `GET /v2/Services/{serviceSid}/Users/{userSid}/Channels/{channelSid}`
- `update(serviceSid:userSid:channelSid:_:)`: `POST /v2/Services/{serviceSid}/Users/{userSid}/Channels/{channelSid}`
- `delete(serviceSid:userSid:channelSid:_:)`: `DELETE /v2/Services/{serviceSid}/Users/{userSid}/Channels/{channelSid}`

### `TwilioChatContracts.API.V3.Services.Channels`

- `update(serviceSid:sid:_:_:)`: `POST /v3/Services/{serviceSid}/Channels/{sid}`

### `TwilioContentContracts.API.V1.Content`

- `list(_:)`: `GET /v1/Content`
- `create(_:)`: `POST /v1/Content`
- `get(contentSid:)`: `GET /v1/Content/{contentSid}`
- `update(contentSid:_:)`: `PUT /v1/Content/{contentSid}`
- `delete(contentSid:)`: `DELETE /v1/Content/{contentSid}`

### `TwilioContentContracts.API.V1.Content.ApprovalRequests`

- `get(contentSid:)`: `GET /v1/Content/{contentSid}/ApprovalRequests`

### `TwilioContentContracts.API.V1.Content.ApprovalRequests.Whatsapp`

- `create(contentSid:_:)`: `POST /v1/Content/{contentSid}/ApprovalRequests/whatsapp`
- `update(contentSid:_:)`: `PATCH /v1/Content/{contentSid}/ApprovalRequests/whatsapp`

### `TwilioContentContracts.API.V1.ContentAndApprovals`

- `list(_:)`: `GET /v1/ContentAndApprovals`

### `TwilioContentContracts.API.V1.LegacyContent`

- `list(_:)`: `GET /v1/LegacyContent`

### `TwilioContentContracts.API.V2.Content`

- `list(_:)`: `GET /v2/Content`

### `TwilioContentContracts.API.V2.ContentAndApprovals`

- `list(_:)`: `GET /v2/ContentAndApprovals`

### `TwilioContracts.API.Accounts`

- `get(accountSid:)`: `GET /2010-04-01/Accounts/{accountSid}.json`
- `update(accountSid:_:)`: `POST /2010-04-01/Accounts/{accountSid}.json`
- `list(_:)`: `GET /2010-04-01/Accounts.json`
- `create(_:)`: `POST /2010-04-01/Accounts.json`
- `createToken(accountSid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/Tokens.json`

### `TwilioContracts1.Accounts.Addresses`

- `get(accountSid:addressSid:)`: `GET /2010-04-01/Accounts/{accountSid}/Addresses/{addressSid}.json`
- `update(accountSid:addressSid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/Addresses/{addressSid}.json`
- `delete(accountSid:addressSid:)`: `DELETE /2010-04-01/Accounts/{accountSid}/Addresses/{addressSid}.json`
- `list(accountSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/Addresses.json`
- `create(accountSid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/Addresses.json`

### `TwilioContracts1.Accounts.Addresses.DependentPhoneNumbers`

- `list(accountSid:addressSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/Addresses/{addressSid}/DependentPhoneNumbers.json`

### `TwilioContracts1.Accounts.Applications`

- `get(accountSid:sid:)`: `GET /2010-04-01/Accounts/{accountSid}/Applications/{sid}.json`
- `update(accountSid:sid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/Applications/{sid}.json`
- `delete(accountSid:sid:)`: `DELETE /2010-04-01/Accounts/{accountSid}/Applications/{sid}.json`
- `list(accountSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/Applications.json`
- `create(accountSid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/Applications.json`

### `TwilioContracts1.Accounts.AuthorizedConnectApps`

- `get(accountSid:connectAppSid:)`: `GET /2010-04-01/Accounts/{accountSid}/AuthorizedConnectApps/{connectAppSid}.json`
- `list(accountSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/AuthorizedConnectApps.json`

### `TwilioContracts1.Accounts.AvailablePhoneNumbers`

- `get(accountSid:countryCode:)`: `GET /2010-04-01/Accounts/{accountSid}/AvailablePhoneNumbers/{countryCode}.json`
- `list(accountSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/AvailablePhoneNumbers.json`

### `TwilioContracts1.Accounts.AvailablePhoneNumbers.Local`

- `list(accountSid:countryCode:_:)`: `GET /2010-04-01/Accounts/{accountSid}/AvailablePhoneNumbers/{countryCode}/Local.json`

### `TwilioContracts1.Accounts.AvailablePhoneNumbers.MachineToMachine`

- `list(accountSid:countryCode:_:)`: `GET /2010-04-01/Accounts/{accountSid}/AvailablePhoneNumbers/{countryCode}/MachineToMachine.json`

### `TwilioContracts1.Accounts.AvailablePhoneNumbers.Mobile`

- `list(accountSid:countryCode:_:)`: `GET /2010-04-01/Accounts/{accountSid}/AvailablePhoneNumbers/{countryCode}/Mobile.json`

### `TwilioContracts1.Accounts.AvailablePhoneNumbers.National`

- `list(accountSid:countryCode:_:)`: `GET /2010-04-01/Accounts/{accountSid}/AvailablePhoneNumbers/{countryCode}/National.json`

### `TwilioContracts1.Accounts.AvailablePhoneNumbers.SharedCost`

- `list(accountSid:countryCode:_:)`: `GET /2010-04-01/Accounts/{accountSid}/AvailablePhoneNumbers/{countryCode}/SharedCost.json`

### `TwilioContracts1.Accounts.AvailablePhoneNumbers.TollFree`

- `list(accountSid:countryCode:_:)`: `GET /2010-04-01/Accounts/{accountSid}/AvailablePhoneNumbers/{countryCode}/TollFree.json`

### `TwilioContracts1.Accounts.AvailablePhoneNumbers.Voip`

- `list(accountSid:countryCode:_:)`: `GET /2010-04-01/Accounts/{accountSid}/AvailablePhoneNumbers/{countryCode}/Voip.json`

### `TwilioContracts1.Accounts.Balance`

- `get(accountSid:)`: `GET /2010-04-01/Accounts/{accountSid}/Balance.json`

### `TwilioContracts1.Accounts.Calls`

- `get(accountSid:callSid:)`: `GET /2010-04-01/Accounts/{accountSid}/Calls/{callSid}.json`
- `update(accountSid:callSid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/Calls/{callSid}.json`
- `delete(accountSid:callSid:)`: `DELETE /2010-04-01/Accounts/{accountSid}/Calls/{callSid}.json`
- `list(accountSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/Calls.json`
- `create(accountSid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/Calls.json`
- `createUserDefinedMessage(accountSid:callSid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/Calls/{callSid}/UserDefinedMessages.json`

### `TwilioContracts1.Accounts.Calls.Events`

- `list(accountSid:callSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/Calls/{callSid}/Events.json`

### `TwilioContracts1.Accounts.Calls.Notifications`

- `get(accountSid:callSid:sid:)`: `GET /2010-04-01/Accounts/{accountSid}/Calls/{callSid}/Notifications/{sid}.json`
- `list(accountSid:callSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/Calls/{callSid}/Notifications.json`

### `TwilioContracts1.Accounts.Calls.Payments`

- `update(accountSid:callSid:sid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/Calls/{callSid}/Payments/{sid}.json`
- `create(accountSid:callSid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/Calls/{callSid}/Payments.json`

### `TwilioContracts1.Accounts.Calls.Recordings`

- `get(accountSid:callSid:sid:)`: `GET /2010-04-01/Accounts/{accountSid}/Calls/{callSid}/Recordings/{sid}.json`
- `update(accountSid:callSid:sid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/Calls/{callSid}/Recordings/{sid}.json`
- `delete(accountSid:callSid:sid:)`: `DELETE /2010-04-01/Accounts/{accountSid}/Calls/{callSid}/Recordings/{sid}.json`
- `list(accountSid:callSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/Calls/{callSid}/Recordings.json`
- `create(accountSid:callSid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/Calls/{callSid}/Recordings.json`

### `TwilioContracts1.Accounts.Calls.Siprec`

- `update(accountSid:callSid:sid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/Calls/{callSid}/Siprec/{sid}.json`
- `create(accountSid:callSid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/Calls/{callSid}/Siprec.json`

### `TwilioContracts1.Accounts.Calls.Streams`

- `update(accountSid:callSid:sid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/Calls/{callSid}/Streams/{sid}.json`
- `create(accountSid:callSid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/Calls/{callSid}/Streams.json`

### `TwilioContracts1.Accounts.Calls.Transcriptions`

- `update(accountSid:callSid:sid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/Calls/{callSid}/Transcriptions/{sid}.json`
- `create(accountSid:callSid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/Calls/{callSid}/Transcriptions.json`

### `TwilioContracts1.Accounts.Calls.UserDefinedMessageSubscriptions`

- `delete(accountSid:callSid:sid:)`: `DELETE /2010-04-01/Accounts/{accountSid}/Calls/{callSid}/UserDefinedMessageSubscriptions/{sid}.json`
- `create(accountSid:callSid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/Calls/{callSid}/UserDefinedMessageSubscriptions.json`

### `TwilioContracts1.Accounts.Conferences`

- `get(accountSid:conferenceSid:)`: `GET /2010-04-01/Accounts/{accountSid}/Conferences/{conferenceSid}.json`
- `update(accountSid:conferenceSid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/Conferences/{conferenceSid}.json`
- `list(accountSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/Conferences.json`

### `TwilioContracts1.Accounts.Conferences.Participants`

- `get(accountSid:conferenceSid:callSid:)`: `GET /2010-04-01/Accounts/{accountSid}/Conferences/{conferenceSid}/Participants/{callSid}.json`
- `update(accountSid:conferenceSid:callSid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/Conferences/{conferenceSid}/Participants/{callSid}.json`
- `delete(accountSid:conferenceSid:callSid:)`: `DELETE /2010-04-01/Accounts/{accountSid}/Conferences/{conferenceSid}/Participants/{callSid}.json`
- `list(accountSid:conferenceSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/Conferences/{conferenceSid}/Participants.json`
- `create(accountSid:conferenceSid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/Conferences/{conferenceSid}/Participants.json`

### `TwilioContracts1.Accounts.Conferences.Recordings`

- `get(accountSid:conferenceSid:sid:)`: `GET /2010-04-01/Accounts/{accountSid}/Conferences/{conferenceSid}/Recordings/{sid}.json`
- `update(accountSid:conferenceSid:sid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/Conferences/{conferenceSid}/Recordings/{sid}.json`
- `delete(accountSid:conferenceSid:sid:)`: `DELETE /2010-04-01/Accounts/{accountSid}/Conferences/{conferenceSid}/Recordings/{sid}.json`
- `list(accountSid:conferenceSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/Conferences/{conferenceSid}/Recordings.json`

### `TwilioContracts1.Accounts.ConnectApps`

- `get(accountSid:sid:)`: `GET /2010-04-01/Accounts/{accountSid}/ConnectApps/{sid}.json`
- `update(accountSid:sid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/ConnectApps/{sid}.json`
- `delete(accountSid:sid:)`: `DELETE /2010-04-01/Accounts/{accountSid}/ConnectApps/{sid}.json`
- `list(accountSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/ConnectApps.json`

### `TwilioContracts1.Accounts.IncomingPhoneNumbers`

- `get(accountSid:resourceSid:)`: `GET /2010-04-01/Accounts/{accountSid}/IncomingPhoneNumbers/{resourceSid}.json`
- `update(accountSid:resourceSid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/IncomingPhoneNumbers/{resourceSid}.json`
- `delete(accountSid:resourceSid:)`: `DELETE /2010-04-01/Accounts/{accountSid}/IncomingPhoneNumbers/{resourceSid}.json`
- `list(accountSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/IncomingPhoneNumbers.json`
- `create(accountSid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/IncomingPhoneNumbers.json`

### `TwilioContracts1.Accounts.IncomingPhoneNumbers.AssignedAddOns`

- `get(accountSid:resourceSid:assignedAddOnSid:)`: `GET /2010-04-01/Accounts/{accountSid}/IncomingPhoneNumbers/{resourceSid}/AssignedAddOns/{assignedAddOnSid}.json`
- `delete(accountSid:resourceSid:assignedAddOnSid:)`: `DELETE /2010-04-01/Accounts/{accountSid}/IncomingPhoneNumbers/{resourceSid}/AssignedAddOns/{assignedAddOnSid}.json`
- `list(accountSid:resourceSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/IncomingPhoneNumbers/{resourceSid}/AssignedAddOns.json`
- `create(accountSid:resourceSid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/IncomingPhoneNumbers/{resourceSid}/AssignedAddOns.json`

### `TwilioContracts1.Accounts.IncomingPhoneNumbers.AssignedAddOns.Extensions`

- `get(accountSid:resourceSid:assignedAddOnSid:sid:)`: `GET /2010-04-01/Accounts/{accountSid}/IncomingPhoneNumbers/{resourceSid}/AssignedAddOns/{assignedAddOnSid}/Extensions/{sid}.json`
- `list(accountSid:resourceSid:assignedAddOnSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/IncomingPhoneNumbers/{resourceSid}/AssignedAddOns/{assignedAddOnSid}/Extensions.json`

### `TwilioContracts1.Accounts.IncomingPhoneNumbers.Local`

- `list(accountSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/IncomingPhoneNumbers/Local.json`
- `create(accountSid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/IncomingPhoneNumbers/Local.json`

### `TwilioContracts1.Accounts.IncomingPhoneNumbers.Mobile`

- `list(accountSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/IncomingPhoneNumbers/Mobile.json`
- `create(accountSid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/IncomingPhoneNumbers/Mobile.json`

### `TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree`

- `list(accountSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/IncomingPhoneNumbers/TollFree.json`
- `create(accountSid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/IncomingPhoneNumbers/TollFree.json`

### `TwilioContracts1.Accounts.Keys`

- `get(accountSid:sid:)`: `GET /2010-04-01/Accounts/{accountSid}/Keys/{sid}.json`
- `update(accountSid:sid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/Keys/{sid}.json`
- `delete(accountSid:sid:)`: `DELETE /2010-04-01/Accounts/{accountSid}/Keys/{sid}.json`
- `list(accountSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/Keys.json`
- `create(accountSid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/Keys.json`

### `TwilioContracts2.Accounts.Messages`

- `get(accountSid:messageSid:)`: `GET /2010-04-01/Accounts/{accountSid}/Messages/{messageSid}.json`
- `update(accountSid:messageSid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/Messages/{messageSid}.json`
- `delete(accountSid:messageSid:)`: `DELETE /2010-04-01/Accounts/{accountSid}/Messages/{messageSid}.json`
- `list(accountSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/Messages.json`
- `create(accountSid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/Messages.json`
- `feedback(accountSid:messageSid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/Messages/{messageSid}/Feedback.json`

### `TwilioContracts2.Accounts.Messages.Media`

- `get(accountSid:messageSid:sid:)`: `GET /2010-04-01/Accounts/{accountSid}/Messages/{messageSid}/Media/{sid}.json`
- `delete(accountSid:messageSid:sid:)`: `DELETE /2010-04-01/Accounts/{accountSid}/Messages/{messageSid}/Media/{sid}.json`
- `list(accountSid:messageSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/Messages/{messageSid}/Media.json`

### `TwilioContracts2.Accounts.Notifications`

- `get(accountSid:sid:)`: `GET /2010-04-01/Accounts/{accountSid}/Notifications/{sid}.json`
- `list(accountSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/Notifications.json`

### `TwilioContracts2.Accounts.OutgoingCallerIds`

- `get(accountSid:sid:)`: `GET /2010-04-01/Accounts/{accountSid}/OutgoingCallerIds/{sid}.json`
- `update(accountSid:sid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/OutgoingCallerIds/{sid}.json`
- `delete(accountSid:sid:)`: `DELETE /2010-04-01/Accounts/{accountSid}/OutgoingCallerIds/{sid}.json`
- `list(accountSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/OutgoingCallerIds.json`
- `create(accountSid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/OutgoingCallerIds.json`

### `TwilioContracts2.Accounts.Queues`

- `get(accountSid:queueSid:)`: `GET /2010-04-01/Accounts/{accountSid}/Queues/{queueSid}.json`
- `update(accountSid:queueSid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/Queues/{queueSid}.json`
- `delete(accountSid:queueSid:)`: `DELETE /2010-04-01/Accounts/{accountSid}/Queues/{queueSid}.json`
- `list(accountSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/Queues.json`
- `create(accountSid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/Queues.json`

### `TwilioContracts2.Accounts.Queues.Members`

- `get(accountSid:queueSid:callSid:)`: `GET /2010-04-01/Accounts/{accountSid}/Queues/{queueSid}/Members/{callSid}.json`
- `update(accountSid:queueSid:callSid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/Queues/{queueSid}/Members/{callSid}.json`
- `list(accountSid:queueSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/Queues/{queueSid}/Members.json`

### `TwilioContracts2.Accounts.Recordings`

- `get(accountSid:recordingSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/Recordings/{recordingSid}.json`
- `delete(accountSid:recordingSid:)`: `DELETE /2010-04-01/Accounts/{accountSid}/Recordings/{recordingSid}.json`
- `list(accountSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/Recordings.json`

### `TwilioContracts2.Accounts.Recordings.AddOnResults`

- `get(accountSid:recordingSid:addOnResultSid:)`: `GET /2010-04-01/Accounts/{accountSid}/Recordings/{recordingSid}/AddOnResults/{addOnResultSid}.json`
- `delete(accountSid:recordingSid:addOnResultSid:)`: `DELETE /2010-04-01/Accounts/{accountSid}/Recordings/{recordingSid}/AddOnResults/{addOnResultSid}.json`
- `list(accountSid:recordingSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/Recordings/{recordingSid}/AddOnResults.json`

### `TwilioContracts2.Accounts.Recordings.AddOnResults.Payloads`

- `get(accountSid:recordingSid:addOnResultSid:payloadSid:)`: `GET /2010-04-01/Accounts/{accountSid}/Recordings/{recordingSid}/AddOnResults/{addOnResultSid}/Payloads/{payloadSid}.json`
- `delete(accountSid:recordingSid:addOnResultSid:payloadSid:)`: `DELETE /2010-04-01/Accounts/{accountSid}/Recordings/{recordingSid}/AddOnResults/{addOnResultSid}/Payloads/{payloadSid}.json`
- `list(accountSid:recordingSid:addOnResultSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/Recordings/{recordingSid}/AddOnResults/{addOnResultSid}/Payloads.json`

### `TwilioContracts2.Accounts.Recordings.AddOnResults.Payloads.Data`

- `get(accountSid:recordingSid:addOnResultSid:payloadSid:)`: `GET /2010-04-01/Accounts/{accountSid}/Recordings/{recordingSid}/AddOnResults/{addOnResultSid}/Payloads/{payloadSid}/Data.json`

### `TwilioContracts2.Accounts.Recordings.Transcriptions`

- `get(accountSid:recordingSid:sid:)`: `GET /2010-04-01/Accounts/{accountSid}/Recordings/{recordingSid}/Transcriptions/{sid}.json`
- `delete(accountSid:recordingSid:sid:)`: `DELETE /2010-04-01/Accounts/{accountSid}/Recordings/{recordingSid}/Transcriptions/{sid}.json`
- `list(accountSid:recordingSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/Recordings/{recordingSid}/Transcriptions.json`

### `TwilioContracts2.Accounts.SIP.CredentialLists`

- `get(accountSid:credentialListSid:)`: `GET /2010-04-01/Accounts/{accountSid}/SIP/CredentialLists/{credentialListSid}.json`
- `update(accountSid:credentialListSid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/SIP/CredentialLists/{credentialListSid}.json`
- `delete(accountSid:credentialListSid:)`: `DELETE /2010-04-01/Accounts/{accountSid}/SIP/CredentialLists/{credentialListSid}.json`
- `list(accountSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/SIP/CredentialLists.json`
- `create(accountSid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/SIP/CredentialLists.json`

### `TwilioContracts2.Accounts.SIP.CredentialLists.Credentials`

- `get(accountSid:credentialListSid:sid:)`: `GET /2010-04-01/Accounts/{accountSid}/SIP/CredentialLists/{credentialListSid}/Credentials/{sid}.json`
- `update(accountSid:credentialListSid:sid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/SIP/CredentialLists/{credentialListSid}/Credentials/{sid}.json`
- `delete(accountSid:credentialListSid:sid:)`: `DELETE /2010-04-01/Accounts/{accountSid}/SIP/CredentialLists/{credentialListSid}/Credentials/{sid}.json`
- `list(accountSid:credentialListSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/SIP/CredentialLists/{credentialListSid}/Credentials.json`
- `create(accountSid:credentialListSid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/SIP/CredentialLists/{credentialListSid}/Credentials.json`

### `TwilioContracts2.Accounts.SIP.Domains`

- `get(accountSid:domainSid:)`: `GET /2010-04-01/Accounts/{accountSid}/SIP/Domains/{domainSid}.json`
- `update(accountSid:domainSid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/SIP/Domains/{domainSid}.json`
- `delete(accountSid:domainSid:)`: `DELETE /2010-04-01/Accounts/{accountSid}/SIP/Domains/{domainSid}.json`
- `list(accountSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/SIP/Domains.json`
- `create(accountSid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/SIP/Domains.json`

### `TwilioContracts2.Accounts.SIP.Domains.Auth.Calls.CredentialListMappings`

- `get(accountSid:domainSid:sid:)`: `GET /2010-04-01/Accounts/{accountSid}/SIP/Domains/{domainSid}/Auth/Calls/CredentialListMappings/{sid}.json`
- `delete(accountSid:domainSid:sid:)`: `DELETE /2010-04-01/Accounts/{accountSid}/SIP/Domains/{domainSid}/Auth/Calls/CredentialListMappings/{sid}.json`
- `list(accountSid:domainSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/SIP/Domains/{domainSid}/Auth/Calls/CredentialListMappings.json`
- `create(accountSid:domainSid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/SIP/Domains/{domainSid}/Auth/Calls/CredentialListMappings.json`

### `TwilioContracts2.Accounts.SIP.Domains.Auth.Calls.IpAccessControlListMappings`

- `get(accountSid:domainSid:sid:)`: `GET /2010-04-01/Accounts/{accountSid}/SIP/Domains/{domainSid}/Auth/Calls/IpAccessControlListMappings/{sid}.json`
- `delete(accountSid:domainSid:sid:)`: `DELETE /2010-04-01/Accounts/{accountSid}/SIP/Domains/{domainSid}/Auth/Calls/IpAccessControlListMappings/{sid}.json`
- `list(accountSid:domainSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/SIP/Domains/{domainSid}/Auth/Calls/IpAccessControlListMappings.json`
- `create(accountSid:domainSid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/SIP/Domains/{domainSid}/Auth/Calls/IpAccessControlListMappings.json`

### `TwilioContracts2.Accounts.SIP.Domains.Auth.Registrations.CredentialListMappings`

- `get(accountSid:domainSid:sid:)`: `GET /2010-04-01/Accounts/{accountSid}/SIP/Domains/{domainSid}/Auth/Registrations/CredentialListMappings/{sid}.json`
- `delete(accountSid:domainSid:sid:)`: `DELETE /2010-04-01/Accounts/{accountSid}/SIP/Domains/{domainSid}/Auth/Registrations/CredentialListMappings/{sid}.json`
- `list(accountSid:domainSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/SIP/Domains/{domainSid}/Auth/Registrations/CredentialListMappings.json`
- `create(accountSid:domainSid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/SIP/Domains/{domainSid}/Auth/Registrations/CredentialListMappings.json`

### `TwilioContracts2.Accounts.SIP.Domains.CredentialListMappings`

- `get(accountSid:domainSid:sid:)`: `GET /2010-04-01/Accounts/{accountSid}/SIP/Domains/{domainSid}/CredentialListMappings/{sid}.json`
- `delete(accountSid:domainSid:sid:)`: `DELETE /2010-04-01/Accounts/{accountSid}/SIP/Domains/{domainSid}/CredentialListMappings/{sid}.json`
- `list(accountSid:domainSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/SIP/Domains/{domainSid}/CredentialListMappings.json`
- `create(accountSid:domainSid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/SIP/Domains/{domainSid}/CredentialListMappings.json`

### `TwilioContracts2.Accounts.SIP.Domains.IpAccessControlListMappings`

- `get(accountSid:domainSid:sid:)`: `GET /2010-04-01/Accounts/{accountSid}/SIP/Domains/{domainSid}/IpAccessControlListMappings/{sid}.json`
- `delete(accountSid:domainSid:sid:)`: `DELETE /2010-04-01/Accounts/{accountSid}/SIP/Domains/{domainSid}/IpAccessControlListMappings/{sid}.json`
- `list(accountSid:domainSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/SIP/Domains/{domainSid}/IpAccessControlListMappings.json`
- `create(accountSid:domainSid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/SIP/Domains/{domainSid}/IpAccessControlListMappings.json`

### `TwilioContracts2.Accounts.SIP.IpAccessControlLists`

- `get(accountSid:ipAccessControlListSid:)`: `GET /2010-04-01/Accounts/{accountSid}/SIP/IpAccessControlLists/{ipAccessControlListSid}.json`
- `update(accountSid:ipAccessControlListSid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/SIP/IpAccessControlLists/{ipAccessControlListSid}.json`
- `delete(accountSid:ipAccessControlListSid:)`: `DELETE /2010-04-01/Accounts/{accountSid}/SIP/IpAccessControlLists/{ipAccessControlListSid}.json`
- `list(accountSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/SIP/IpAccessControlLists.json`
- `create(accountSid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/SIP/IpAccessControlLists.json`

### `TwilioContracts2.Accounts.SIP.IpAccessControlLists.IpAddresses`

- `get(accountSid:ipAccessControlListSid:sid:)`: `GET /2010-04-01/Accounts/{accountSid}/SIP/IpAccessControlLists/{ipAccessControlListSid}/IpAddresses/{sid}.json`
- `update(accountSid:ipAccessControlListSid:sid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/SIP/IpAccessControlLists/{ipAccessControlListSid}/IpAddresses/{sid}.json`
- `delete(accountSid:ipAccessControlListSid:sid:)`: `DELETE /2010-04-01/Accounts/{accountSid}/SIP/IpAccessControlLists/{ipAccessControlListSid}/IpAddresses/{sid}.json`
- `list(accountSid:ipAccessControlListSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/SIP/IpAccessControlLists/{ipAccessControlListSid}/IpAddresses.json`
- `create(accountSid:ipAccessControlListSid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/SIP/IpAccessControlLists/{ipAccessControlListSid}/IpAddresses.json`

### `TwilioContracts2.Accounts.SMS.ShortCodes`

- `get(accountSid:sid:)`: `GET /2010-04-01/Accounts/{accountSid}/SMS/ShortCodes/{sid}.json`
- `update(accountSid:sid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/SMS/ShortCodes/{sid}.json`
- `list(accountSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/SMS/ShortCodes.json`

### `TwilioContracts2.Accounts.SigningKeys`

- `get(accountSid:sid:)`: `GET /2010-04-01/Accounts/{accountSid}/SigningKeys/{sid}.json`
- `update(accountSid:sid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/SigningKeys/{sid}.json`
- `delete(accountSid:sid:)`: `DELETE /2010-04-01/Accounts/{accountSid}/SigningKeys/{sid}.json`
- `list(accountSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/SigningKeys.json`
- `create(accountSid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/SigningKeys.json`

### `TwilioContracts2.Accounts.Transcriptions`

- `get(accountSid:sid:)`: `GET /2010-04-01/Accounts/{accountSid}/Transcriptions/{sid}.json`
- `delete(accountSid:sid:)`: `DELETE /2010-04-01/Accounts/{accountSid}/Transcriptions/{sid}.json`
- `list(accountSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/Transcriptions.json`

### `TwilioContracts2.Accounts.Usage.Records`

- `list(accountSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/Usage/Records.json`

### `TwilioContracts2.Accounts.Usage.Records.AllTime`

- `list(accountSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/Usage/Records/AllTime.json`

### `TwilioContracts2.Accounts.Usage.Records.Daily`

- `list(accountSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/Usage/Records/Daily.json`

### `TwilioContracts2.Accounts.Usage.Records.LastMonth`

- `list(accountSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/Usage/Records/LastMonth.json`

### `TwilioContracts2.Accounts.Usage.Records.Monthly`

- `list(accountSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/Usage/Records/Monthly.json`

### `TwilioContracts2.Accounts.Usage.Records.ThisMonth`

- `list(accountSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/Usage/Records/ThisMonth.json`

### `TwilioContracts2.Accounts.Usage.Records.Today`

- `list(accountSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/Usage/Records/Today.json`

### `TwilioContracts2.Accounts.Usage.Records.Yearly`

- `list(accountSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/Usage/Records/Yearly.json`

### `TwilioContracts2.Accounts.Usage.Records.Yesterday`

- `list(accountSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/Usage/Records/Yesterday.json`

### `TwilioContracts2.Accounts.Usage.Triggers`

- `get(accountSid:sid:)`: `GET /2010-04-01/Accounts/{accountSid}/Usage/Triggers/{sid}.json`
- `update(accountSid:sid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/Usage/Triggers/{sid}.json`
- `delete(accountSid:sid:)`: `DELETE /2010-04-01/Accounts/{accountSid}/Usage/Triggers/{sid}.json`
- `list(accountSid:_:)`: `GET /2010-04-01/Accounts/{accountSid}/Usage/Triggers.json`
- `create(accountSid:_:)`: `POST /2010-04-01/Accounts/{accountSid}/Usage/Triggers.json`

### `TwilioConversationsContracts1.V1.Configuration`

- `get()`: `GET /v1/Configuration`
- `update(_:)`: `POST /v1/Configuration`

### `TwilioConversationsContracts1.V1.Configuration.Addresses`

- `list(_:)`: `GET /v1/Configuration/Addresses`
- `create(_:)`: `POST /v1/Configuration/Addresses`
- `get(sid:)`: `GET /v1/Configuration/Addresses/{sid}`
- `update(sid:_:)`: `POST /v1/Configuration/Addresses/{sid}`
- `delete(sid:)`: `DELETE /v1/Configuration/Addresses/{sid}`

### `TwilioConversationsContracts1.V1.Configuration.Webhooks`

- `get()`: `GET /v1/Configuration/Webhooks`
- `update(_:)`: `POST /v1/Configuration/Webhooks`

### `TwilioConversationsContracts1.V1.ConversationWithParticipants`

- `create(_:_:)`: `POST /v1/ConversationWithParticipants`

### `TwilioConversationsContracts1.V1.Conversations`

- `list(_:)`: `GET /v1/Conversations`
- `create(_:_:)`: `POST /v1/Conversations`
- `get(conversationSid:)`: `GET /v1/Conversations/{conversationSid}`
- `update(conversationSid:_:_:)`: `POST /v1/Conversations/{conversationSid}`
- `delete(conversationSid:_:)`: `DELETE /v1/Conversations/{conversationSid}`

### `TwilioConversationsContracts1.V1.Conversations.Messages`

- `list(conversationSid:_:)`: `GET /v1/Conversations/{conversationSid}/Messages`
- `create(conversationSid:_:_:)`: `POST /v1/Conversations/{conversationSid}/Messages`
- `get(conversationSid:messageSid:)`: `GET /v1/Conversations/{conversationSid}/Messages/{messageSid}`
- `update(conversationSid:messageSid:_:_:)`: `POST /v1/Conversations/{conversationSid}/Messages/{messageSid}`
- `delete(conversationSid:messageSid:_:)`: `DELETE /v1/Conversations/{conversationSid}/Messages/{messageSid}`

### `TwilioConversationsContracts1.V1.Conversations.Messages.Receipts`

- `get(conversationSid:messageSid:sid:)`: `GET /v1/Conversations/{conversationSid}/Messages/{messageSid}/Receipts/{sid}`
- `list(conversationSid:messageSid:_:)`: `GET /v1/Conversations/{conversationSid}/Messages/{messageSid}/Receipts`

### `TwilioConversationsContracts1.V1.Conversations.Participants`

- `list(conversationSid:_:)`: `GET /v1/Conversations/{conversationSid}/Participants`
- `create(conversationSid:_:_:)`: `POST /v1/Conversations/{conversationSid}/Participants`
- `get(conversationSid:sid:)`: `GET /v1/Conversations/{conversationSid}/Participants/{sid}`
- `update(conversationSid:sid:_:_:)`: `POST /v1/Conversations/{conversationSid}/Participants/{sid}`
- `delete(conversationSid:sid:_:)`: `DELETE /v1/Conversations/{conversationSid}/Participants/{sid}`

### `TwilioConversationsContracts1.V1.Conversations.Webhooks`

- `list(conversationSid:_:)`: `GET /v1/Conversations/{conversationSid}/Webhooks`
- `create(conversationSid:_:)`: `POST /v1/Conversations/{conversationSid}/Webhooks`
- `get(conversationSid:sid:)`: `GET /v1/Conversations/{conversationSid}/Webhooks/{sid}`
- `update(conversationSid:sid:_:)`: `POST /v1/Conversations/{conversationSid}/Webhooks/{sid}`
- `delete(conversationSid:sid:)`: `DELETE /v1/Conversations/{conversationSid}/Webhooks/{sid}`

### `TwilioConversationsContracts1.V1.Credentials`

- `list(_:)`: `GET /v1/Credentials`
- `create(_:)`: `POST /v1/Credentials`
- `get(sid:)`: `GET /v1/Credentials/{sid}`
- `update(sid:_:)`: `POST /v1/Credentials/{sid}`
- `delete(sid:)`: `DELETE /v1/Credentials/{sid}`

### `TwilioConversationsContracts1.V1.ParticipantConversations`

- `list(_:)`: `GET /v1/ParticipantConversations`

### `TwilioConversationsContracts1.V1.Roles`

- `list(_:)`: `GET /v1/Roles`
- `create(_:)`: `POST /v1/Roles`
- `get(sid:)`: `GET /v1/Roles/{sid}`
- `update(sid:_:)`: `POST /v1/Roles/{sid}`
- `delete(sid:)`: `DELETE /v1/Roles/{sid}`

### `TwilioConversationsContracts1.V1.Services`

- `list(_:)`: `GET /v1/Services`
- `create(_:)`: `POST /v1/Services`
- `createConversationWithParticipant(chatServiceSid:_:_:)`: `POST /v1/Services/{chatServiceSid}/ConversationWithParticipants`
- `get(chatServiceSid:)`: `GET /v1/Services/{chatServiceSid}`
- `delete(chatServiceSid:)`: `DELETE /v1/Services/{chatServiceSid}`

### `TwilioConversationsContracts1.V1.Services.Bindings`

- `get(chatServiceSid:sid:)`: `GET /v1/Services/{chatServiceSid}/Bindings/{sid}`
- `delete(chatServiceSid:sid:)`: `DELETE /v1/Services/{chatServiceSid}/Bindings/{sid}`
- `list(chatServiceSid:_:)`: `GET /v1/Services/{chatServiceSid}/Bindings`

### `TwilioConversationsContracts1.V1.Services.Configuration`

- `get(chatServiceSid:)`: `GET /v1/Services/{chatServiceSid}/Configuration`
- `update(chatServiceSid:_:)`: `POST /v1/Services/{chatServiceSid}/Configuration`

### `TwilioConversationsContracts1.V1.Services.Configuration.Notifications`

- `get(chatServiceSid:)`: `GET /v1/Services/{chatServiceSid}/Configuration/Notifications`
- `update(chatServiceSid:_:)`: `POST /v1/Services/{chatServiceSid}/Configuration/Notifications`

### `TwilioConversationsContracts1.V1.Services.Configuration.Webhooks`

- `get(chatServiceSid:)`: `GET /v1/Services/{chatServiceSid}/Configuration/Webhooks`
- `update(chatServiceSid:_:)`: `POST /v1/Services/{chatServiceSid}/Configuration/Webhooks`

### `TwilioConversationsContracts1.V1.Services.Conversations`

- `list(chatServiceSid:_:)`: `GET /v1/Services/{chatServiceSid}/Conversations`
- `create(chatServiceSid:_:_:)`: `POST /v1/Services/{chatServiceSid}/Conversations`
- `get(chatServiceSid:conversationSid:)`: `GET /v1/Services/{chatServiceSid}/Conversations/{conversationSid}`
- `update(chatServiceSid:conversationSid:_:_:)`: `POST /v1/Services/{chatServiceSid}/Conversations/{conversationSid}`
- `delete(chatServiceSid:conversationSid:_:)`: `DELETE /v1/Services/{chatServiceSid}/Conversations/{conversationSid}`

### `TwilioConversationsContracts1.V1.Services.Conversations.Messages`

- `list(chatServiceSid:conversationSid:_:)`: `GET /v1/Services/{chatServiceSid}/Conversations/{conversationSid}/Messages`
- `create(chatServiceSid:conversationSid:_:_:)`: `POST /v1/Services/{chatServiceSid}/Conversations/{conversationSid}/Messages`
- `get(chatServiceSid:conversationSid:messageSid:)`: `GET /v1/Services/{chatServiceSid}/Conversations/{conversationSid}/Messages/{messageSid}`
- `update(chatServiceSid:conversationSid:messageSid:_:_:)`: `POST /v1/Services/{chatServiceSid}/Conversations/{conversationSid}/Messages/{messageSid}`
- `delete(chatServiceSid:conversationSid:messageSid:_:)`: `DELETE /v1/Services/{chatServiceSid}/Conversations/{conversationSid}/Messages/{messageSid}`

### `TwilioConversationsContracts1.V1.Services.Conversations.Messages.Receipts`

- `get(chatServiceSid:conversationSid:messageSid:sid:)`: `GET /v1/Services/{chatServiceSid}/Conversations/{conversationSid}/Messages/{messageSid}/Receipts/{sid}`
- `list(chatServiceSid:conversationSid:messageSid:_:)`: `GET /v1/Services/{chatServiceSid}/Conversations/{conversationSid}/Messages/{messageSid}/Receipts`

### `TwilioConversationsContracts1.V1.Services.Conversations.Participants`

- `list(chatServiceSid:conversationSid:_:)`: `GET /v1/Services/{chatServiceSid}/Conversations/{conversationSid}/Participants`
- `create(chatServiceSid:conversationSid:_:_:)`: `POST /v1/Services/{chatServiceSid}/Conversations/{conversationSid}/Participants`
- `get(chatServiceSid:conversationSid:sid:)`: `GET /v1/Services/{chatServiceSid}/Conversations/{conversationSid}/Participants/{sid}`
- `update(chatServiceSid:conversationSid:sid:_:_:)`: `POST /v1/Services/{chatServiceSid}/Conversations/{conversationSid}/Participants/{sid}`
- `delete(chatServiceSid:conversationSid:sid:_:)`: `DELETE /v1/Services/{chatServiceSid}/Conversations/{conversationSid}/Participants/{sid}`

### `TwilioConversationsContracts1.V1.Services.Conversations.Webhooks`

- `list(chatServiceSid:conversationSid:_:)`: `GET /v1/Services/{chatServiceSid}/Conversations/{conversationSid}/Webhooks`
- `create(chatServiceSid:conversationSid:_:)`: `POST /v1/Services/{chatServiceSid}/Conversations/{conversationSid}/Webhooks`
- `get(chatServiceSid:conversationSid:sid:)`: `GET /v1/Services/{chatServiceSid}/Conversations/{conversationSid}/Webhooks/{sid}`
- `update(chatServiceSid:conversationSid:sid:_:)`: `POST /v1/Services/{chatServiceSid}/Conversations/{conversationSid}/Webhooks/{sid}`
- `delete(chatServiceSid:conversationSid:sid:)`: `DELETE /v1/Services/{chatServiceSid}/Conversations/{conversationSid}/Webhooks/{sid}`

### `TwilioConversationsContracts1.V1.Services.ParticipantConversations`

- `list(chatServiceSid:_:)`: `GET /v1/Services/{chatServiceSid}/ParticipantConversations`

### `TwilioConversationsContracts1.V1.Services.Roles`

- `list(chatServiceSid:_:)`: `GET /v1/Services/{chatServiceSid}/Roles`
- `create(chatServiceSid:_:)`: `POST /v1/Services/{chatServiceSid}/Roles`
- `get(chatServiceSid:sid:)`: `GET /v1/Services/{chatServiceSid}/Roles/{sid}`
- `update(chatServiceSid:sid:_:)`: `POST /v1/Services/{chatServiceSid}/Roles/{sid}`
- `delete(chatServiceSid:sid:)`: `DELETE /v1/Services/{chatServiceSid}/Roles/{sid}`

### `TwilioConversationsContracts1.V1.Services.Users`

- `list(chatServiceSid:_:)`: `GET /v1/Services/{chatServiceSid}/Users`
- `create(chatServiceSid:_:_:)`: `POST /v1/Services/{chatServiceSid}/Users`
- `get(chatServiceSid:userSid:)`: `GET /v1/Services/{chatServiceSid}/Users/{userSid}`
- `update(chatServiceSid:userSid:_:_:)`: `POST /v1/Services/{chatServiceSid}/Users/{userSid}`
- `delete(chatServiceSid:userSid:_:)`: `DELETE /v1/Services/{chatServiceSid}/Users/{userSid}`

### `TwilioConversationsContracts1.V1.Services.Users.Conversations`

- `get(chatServiceSid:userSid:conversationSid:)`: `GET /v1/Services/{chatServiceSid}/Users/{userSid}/Conversations/{conversationSid}`
- `update(chatServiceSid:userSid:conversationSid:_:)`: `POST /v1/Services/{chatServiceSid}/Users/{userSid}/Conversations/{conversationSid}`
- `delete(chatServiceSid:userSid:conversationSid:)`: `DELETE /v1/Services/{chatServiceSid}/Users/{userSid}/Conversations/{conversationSid}`
- `list(chatServiceSid:userSid:_:)`: `GET /v1/Services/{chatServiceSid}/Users/{userSid}/Conversations`

### `TwilioConversationsContracts1.V1.Users`

- `list(_:)`: `GET /v1/Users`
- `create(_:_:)`: `POST /v1/Users`
- `get(userSid:)`: `GET /v1/Users/{userSid}`
- `update(userSid:_:_:)`: `POST /v1/Users/{userSid}`
- `delete(userSid:_:)`: `DELETE /v1/Users/{userSid}`

### `TwilioConversationsContracts1.V1.Users.Conversations`

- `get(userSid:conversationSid:)`: `GET /v1/Users/{userSid}/Conversations/{conversationSid}`
- `update(userSid:conversationSid:_:)`: `POST /v1/Users/{userSid}/Conversations/{conversationSid}`
- `delete(userSid:conversationSid:)`: `DELETE /v1/Users/{userSid}/Conversations/{conversationSid}`
- `list(userSid:_:)`: `GET /v1/Users/{userSid}/Conversations`

### `TwilioConversationsContracts2.V2.ControlPlane.Configurations`

- `list(_:)`: `GET /v2/ControlPlane/Configurations`
- `create(_:_:)`: `POST /v2/ControlPlane/Configurations`
- `get(id:)`: `GET /v2/ControlPlane/Configurations/{id}`
- `update(id:_:_:)`: `PUT /v2/ControlPlane/Configurations/{id}`
- `patch(id:_:_:)`: `PATCH /v2/ControlPlane/Configurations/{id}`
- `delete(id:_:)`: `DELETE /v2/ControlPlane/Configurations/{id}`

### `TwilioConversationsContracts2.V2.ControlPlane.Operations`

- `get(id:)`: `GET /v2/ControlPlane/Operations/{id}`

### `TwilioConversationsContracts2.V2.Conversations`

- `list(_:)`: `GET /v2/Conversations`
- `create(_:)`: `POST /v2/Conversations`
- `get(conversationId:)`: `GET /v2/Conversations/{conversationId}`
- `update(conversationId:_:)`: `PUT /v2/Conversations/{conversationId}`
- `patch(conversationId:_:)`: `PATCH /v2/Conversations/{conversationId}`
- `delete(conversationId:_:)`: `DELETE /v2/Conversations/{conversationId}`

### `TwilioConversationsContracts2.V2.Conversations.Actions`

- `create(conversationId:_:)`: `POST /v2/Conversations/{conversationId}/Actions`
- `get(conversationId:actionId:)`: `GET /v2/Conversations/{conversationId}/Actions/{actionId}`

### `TwilioConversationsContracts2.V2.Conversations.Communications`

- `list(conversationId:_:)`: `GET /v2/Conversations/{conversationId}/Communications`
- `create(conversationId:_:)`: `POST /v2/Conversations/{conversationId}/Communications`
- `get(conversationId:id:)`: `GET /v2/Conversations/{conversationId}/Communications/{id}`

### `TwilioConversationsContracts2.V2.Conversations.Contexts`

- `list(conversationId:_:)`: `GET /v2/Conversations/{conversationId}/Contexts`
- `create(conversationId:_:_:)`: `POST /v2/Conversations/{conversationId}/Contexts`
- `get(conversationId:contextId:)`: `GET /v2/Conversations/{conversationId}/Contexts/{contextId}`
- `delete(conversationId:contextId:)`: `DELETE /v2/Conversations/{conversationId}/Contexts/{contextId}`

### `TwilioConversationsContracts2.V2.Conversations.Participants`

- `list(conversationId:_:)`: `GET /v2/Conversations/{conversationId}/Participants`
- `create(conversationId:_:)`: `POST /v2/Conversations/{conversationId}/Participants`
- `get(conversationId:id:)`: `GET /v2/Conversations/{conversationId}/Participants/{id}`
- `update(conversationId:id:_:)`: `PUT /v2/Conversations/{conversationId}/Participants/{id}`

### `TwilioEventsContracts.API.V1.Schemas`

- `get(id:)`: `GET /v1/Schemas/{id}`

### `TwilioEventsContracts.API.V1.Schemas.Versions`

- `list(id:_:)`: `GET /v1/Schemas/{id}/Versions`
- `get(id:schemaVersion:)`: `GET /v1/Schemas/{id}/Versions/{schemaVersion}`

### `TwilioEventsContracts.API.V1.Sinks`

- `get(sid:)`: `GET /v1/Sinks/{sid}`
- `update(sid:_:)`: `POST /v1/Sinks/{sid}`
- `delete(sid:)`: `DELETE /v1/Sinks/{sid}`
- `list(_:)`: `GET /v1/Sinks`
- `create(_:)`: `POST /v1/Sinks`
- `test(sid:)`: `POST /v1/Sinks/{sid}/Test`
- `validate(sid:_:)`: `POST /v1/Sinks/{sid}/Validate`

### `TwilioEventsContracts.API.V1.Subscriptions`

- `list(_:)`: `GET /v1/Subscriptions`
- `create(_:)`: `POST /v1/Subscriptions`
- `get(subscriptionSid:)`: `GET /v1/Subscriptions/{subscriptionSid}`
- `update(subscriptionSid:_:)`: `POST /v1/Subscriptions/{subscriptionSid}`
- `delete(subscriptionSid:)`: `DELETE /v1/Subscriptions/{subscriptionSid}`

### `TwilioEventsContracts.API.V1.Subscriptions.SubscribedEvents`

- `list(subscriptionSid:_:)`: `GET /v1/Subscriptions/{subscriptionSid}/SubscribedEvents`
- `create(subscriptionSid:_:)`: `POST /v1/Subscriptions/{subscriptionSid}/SubscribedEvents`
- `get(subscriptionSid:type:)`: `GET /v1/Subscriptions/{subscriptionSid}/SubscribedEvents/{type}`
- `update(subscriptionSid:type:_:)`: `POST /v1/Subscriptions/{subscriptionSid}/SubscribedEvents/{type}`
- `delete(subscriptionSid:type:)`: `DELETE /v1/Subscriptions/{subscriptionSid}/SubscribedEvents/{type}`

### `TwilioEventsContracts.API.V1.Types`

- `list(_:)`: `GET /v1/Types`
- `get(type:)`: `GET /v1/Types/{type}`

### `TwilioFlexContracts.API.V1.Account.Provision.Status`

- `get()`: `GET /v1/account/provision/status`

### `TwilioFlexContracts.API.V1.Channels`

- `list(_:)`: `GET /v1/Channels`
- `create(_:)`: `POST /v1/Channels`
- `get(sid:)`: `GET /v1/Channels/{sid}`
- `delete(sid:)`: `DELETE /v1/Channels/{sid}`

### `TwilioFlexContracts.API.V1.Configuration`

- `get(_:)`: `GET /v1/Configuration`
- `update(_:)`: `POST /v1/Configuration`

### `TwilioFlexContracts.API.V1.FlexFlows`

- `list(_:)`: `GET /v1/FlexFlows`
- `create(_:)`: `POST /v1/FlexFlows`
- `get(sid:)`: `GET /v1/FlexFlows/{sid}`
- `update(sid:_:)`: `POST /v1/FlexFlows/{sid}`
- `delete(sid:)`: `DELETE /v1/FlexFlows/{sid}`

### `TwilioFlexContracts.API.V1.Insights.Conversations`

- `list(_:)`: `GET /v1/Insights/Conversations`

### `TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments`

- `list(_:)`: `GET /v1/Insights/QualityManagement/Assessments`
- `create(_:)`: `POST /v1/Insights/QualityManagement/Assessments`
- `update(assessmentSid:_:)`: `POST /v1/Insights/QualityManagement/Assessments/{assessmentSid}`

### `TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Comments`

- `list(_:)`: `GET /v1/Insights/QualityManagement/Assessments/Comments`
- `create(_:)`: `POST /v1/Insights/QualityManagement/Assessments/Comments`

### `TwilioFlexContracts.API.V1.Insights.QualityManagement.Categories`

- `list(_:)`: `GET /v1/Insights/QualityManagement/Categories`
- `create(_:)`: `POST /v1/Insights/QualityManagement/Categories`
- `update(categorySid:_:)`: `POST /v1/Insights/QualityManagement/Categories/{categorySid}`
- `delete(categorySid:)`: `DELETE /v1/Insights/QualityManagement/Categories/{categorySid}`

### `TwilioFlexContracts.API.V1.Insights.QualityManagement.Questionnaires`

- `list(_:)`: `GET /v1/Insights/QualityManagement/Questionnaires`
- `create(_:)`: `POST /v1/Insights/QualityManagement/Questionnaires`
- `get(questionnaireSid:)`: `GET /v1/Insights/QualityManagement/Questionnaires/{questionnaireSid}`
- `update(questionnaireSid:_:)`: `POST /v1/Insights/QualityManagement/Questionnaires/{questionnaireSid}`
- `delete(questionnaireSid:)`: `DELETE /v1/Insights/QualityManagement/Questionnaires/{questionnaireSid}`

### `TwilioFlexContracts.API.V1.Insights.QualityManagement.Questions`

- `list(_:)`: `GET /v1/Insights/QualityManagement/Questions`
- `create(_:)`: `POST /v1/Insights/QualityManagement/Questions`
- `update(questionSid:_:)`: `POST /v1/Insights/QualityManagement/Questions/{questionSid}`
- `delete(questionSid:)`: `DELETE /v1/Insights/QualityManagement/Questions/{questionSid}`

### `TwilioFlexContracts.API.V1.Insights.QualityManagement.Settings.AnswerSets`

- `get()`: `GET /v1/Insights/QualityManagement/Settings/AnswerSets`

### `TwilioFlexContracts.API.V1.Insights.QualityManagement.Settings.CommentTags`

- `get()`: `GET /v1/Insights/QualityManagement/Settings/CommentTags`

### `TwilioFlexContracts.API.V1.Insights.Segments`

- `list(_:)`: `GET /v1/Insights/Segments`

### `TwilioFlexContracts.API.V1.Insights.Session`

- `create()`: `POST /v1/Insights/Session`

### `TwilioFlexContracts.API.V1.Insights.UserRoles`

- `get()`: `GET /v1/Insights/UserRoles`

### `TwilioFlexContracts.API.V1.Interactions`

- `create(_:)`: `POST /v1/Interactions`
- `get(interactionSid:)`: `GET /v1/Interactions/{interactionSid}`
- `update(interactionSid:_:)`: `POST /v1/Interactions/{interactionSid}`

### `TwilioFlexContracts.API.V1.Interactions.Channels`

- `list(interactionSid:_:)`: `GET /v1/Interactions/{interactionSid}/Channels`
- `get(interactionSid:channelSid:)`: `GET /v1/Interactions/{interactionSid}/Channels/{channelSid}`
- `update(interactionSid:channelSid:_:)`: `POST /v1/Interactions/{interactionSid}/Channels/{channelSid}`

### `TwilioFlexContracts.API.V1.Interactions.Channels.Invites`

- `list(interactionSid:channelSid:_:)`: `GET /v1/Interactions/{interactionSid}/Channels/{channelSid}/Invites`
- `create(interactionSid:channelSid:_:)`: `POST /v1/Interactions/{interactionSid}/Channels/{channelSid}/Invites`

### `TwilioFlexContracts.API.V1.Interactions.Channels.Participants`

- `list(interactionSid:channelSid:_:)`: `GET /v1/Interactions/{interactionSid}/Channels/{channelSid}/Participants`
- `create(interactionSid:channelSid:_:)`: `POST /v1/Interactions/{interactionSid}/Channels/{channelSid}/Participants`
- `update(interactionSid:channelSid:sid:_:)`: `POST /v1/Interactions/{interactionSid}/Channels/{channelSid}/Participants/{sid}`

### `TwilioFlexContracts.API.V1.Interactions.Channels.Transfers`

- `create(interactionSid:channelSid:_:)`: `POST /v1/Interactions/{interactionSid}/Channels/{channelSid}/Transfers`
- `get(interactionSid:channelSid:sid:)`: `GET /v1/Interactions/{interactionSid}/Channels/{channelSid}/Transfers/{sid}`
- `update(interactionSid:channelSid:sid:_:)`: `POST /v1/Interactions/{interactionSid}/Channels/{channelSid}/Transfers/{sid}`

### `TwilioFlexContracts.API.V1.PluginService.Configurations`

- `list(_:_:)`: `GET /v1/PluginService/Configurations`
- `create(_:_:)`: `POST /v1/PluginService/Configurations`
- `get(configurationSid:_:)`: `GET /v1/PluginService/Configurations/{configurationSid}`
- `archive(configurationSid:_:)`: `POST /v1/PluginService/Configurations/{configurationSid}/Archive`

### `TwilioFlexContracts.API.V1.PluginService.Configurations.Plugins`

- `list(configurationSid:_:_:)`: `GET /v1/PluginService/Configurations/{configurationSid}/Plugins`
- `get(configurationSid:pluginSid:_:)`: `GET /v1/PluginService/Configurations/{configurationSid}/Plugins/{pluginSid}`

### `TwilioFlexContracts.API.V1.PluginService.Plugins`

- `list(_:_:)`: `GET /v1/PluginService/Plugins`
- `create(_:_:)`: `POST /v1/PluginService/Plugins`
- `get(pluginSid:_:)`: `GET /v1/PluginService/Plugins/{pluginSid}`
- `update(pluginSid:_:_:)`: `POST /v1/PluginService/Plugins/{pluginSid}`
- `archive(pluginSid:_:)`: `POST /v1/PluginService/Plugins/{pluginSid}/Archive`

### `TwilioFlexContracts.API.V1.PluginService.Plugins.Versions`

- `list(pluginSid:_:_:)`: `GET /v1/PluginService/Plugins/{pluginSid}/Versions`
- `create(pluginSid:_:_:)`: `POST /v1/PluginService/Plugins/{pluginSid}/Versions`
- `get(pluginSid:sid:_:)`: `GET /v1/PluginService/Plugins/{pluginSid}/Versions/{sid}`
- `archive(pluginSid:sid:_:)`: `POST /v1/PluginService/Plugins/{pluginSid}/Versions/{sid}/Archive`

### `TwilioFlexContracts.API.V1.PluginService.Releases`

- `list(_:_:)`: `GET /v1/PluginService/Releases`
- `create(_:_:)`: `POST /v1/PluginService/Releases`
- `get(sid:_:)`: `GET /v1/PluginService/Releases/{sid}`

### `TwilioFlexContracts.API.V1.WebChannels`

- `list(_:)`: `GET /v1/WebChannels`
- `create(_:)`: `POST /v1/WebChannels`
- `get(sid:)`: `GET /v1/WebChannels/{sid}`
- `update(sid:_:)`: `POST /v1/WebChannels/{sid}`
- `delete(sid:)`: `DELETE /v1/WebChannels/{sid}`

### `TwilioFlexContracts.API.V2.Instances.Users`

- `get(instanceSid:flexUserSid:)`: `GET /v2/Instances/{instanceSid}/Users/{flexUserSid}`
- `update(instanceSid:flexUserSid:_:)`: `POST /v2/Instances/{instanceSid}/Users/{flexUserSid}`

### `TwilioFlexContracts.API.V2.WebChats`

- `create(_:_:)`: `POST /v2/WebChats`

### `TwilioFrontlineContracts.API.V1.Users`

- `get(sid:)`: `GET /v1/Users/{sid}`
- `update(sid:_:)`: `POST /v1/Users/{sid}`

### `TwilioIAMContracts.API.V1.Account.OAuthApps`

- `update(sid:_:)`: `PUT /v1/Account/OAuthApps/{sid}`
- `delete(sid:)`: `DELETE /v1/Account/OAuthApps/{sid}`
- `create(_:)`: `POST /v1/Account/OAuthApps`

### `TwilioIAMContracts.API.V1.Keys`

- `list(_:)`: `GET /v1/Keys`
- `create(_:)`: `POST /v1/Keys`
- `get(sid:)`: `GET /v1/Keys/{sid}`
- `update(sid:_:)`: `POST /v1/Keys/{sid}`
- `delete(sid:)`: `DELETE /v1/Keys/{sid}`

### `TwilioIAMContracts.API.V1.Roles.Permissions`

- `list(roleSid:_:)`: `GET /v1/Roles/{roleSid}/Permissions`

### `TwilioIAMContracts.API.V1.Token`

- `create(_:)`: `POST /v1/token`

### `TwilioIPMessagingContracts.API.V1.Credentials`

- `list(_:)`: `GET /v1/Credentials`
- `create(_:)`: `POST /v1/Credentials`
- `get(sid:)`: `GET /v1/Credentials/{sid}`
- `update(sid:_:)`: `POST /v1/Credentials/{sid}`
- `delete(sid:)`: `DELETE /v1/Credentials/{sid}`

### `TwilioIPMessagingContracts.API.V1.Services`

- `list(_:)`: `GET /v1/Services`
- `create(_:)`: `POST /v1/Services`
- `get(serviceSid:)`: `GET /v1/Services/{serviceSid}`
- `update(serviceSid:_:)`: `POST /v1/Services/{serviceSid}`
- `delete(serviceSid:)`: `DELETE /v1/Services/{serviceSid}`

### `TwilioIPMessagingContracts.API.V1.Services.Channels`

- `list(serviceSid:_:)`: `GET /v1/Services/{serviceSid}/Channels`
- `create(serviceSid:_:)`: `POST /v1/Services/{serviceSid}/Channels`
- `get(serviceSid:channelSid:)`: `GET /v1/Services/{serviceSid}/Channels/{channelSid}`
- `update(serviceSid:channelSid:_:)`: `POST /v1/Services/{serviceSid}/Channels/{channelSid}`
- `delete(serviceSid:channelSid:)`: `DELETE /v1/Services/{serviceSid}/Channels/{channelSid}`

### `TwilioIPMessagingContracts.API.V1.Services.Channels.Invites`

- `get(serviceSid:channelSid:sid:)`: `GET /v1/Services/{serviceSid}/Channels/{channelSid}/Invites/{sid}`
- `delete(serviceSid:channelSid:sid:)`: `DELETE /v1/Services/{serviceSid}/Channels/{channelSid}/Invites/{sid}`
- `list(serviceSid:channelSid:_:)`: `GET /v1/Services/{serviceSid}/Channels/{channelSid}/Invites`
- `create(serviceSid:channelSid:_:)`: `POST /v1/Services/{serviceSid}/Channels/{channelSid}/Invites`

### `TwilioIPMessagingContracts.API.V1.Services.Channels.Members`

- `get(serviceSid:channelSid:sid:)`: `GET /v1/Services/{serviceSid}/Channels/{channelSid}/Members/{sid}`
- `update(serviceSid:channelSid:sid:_:)`: `POST /v1/Services/{serviceSid}/Channels/{channelSid}/Members/{sid}`
- `delete(serviceSid:channelSid:sid:)`: `DELETE /v1/Services/{serviceSid}/Channels/{channelSid}/Members/{sid}`
- `list(serviceSid:channelSid:_:)`: `GET /v1/Services/{serviceSid}/Channels/{channelSid}/Members`
- `create(serviceSid:channelSid:_:)`: `POST /v1/Services/{serviceSid}/Channels/{channelSid}/Members`

### `TwilioIPMessagingContracts.API.V1.Services.Channels.Messages`

- `get(serviceSid:channelSid:sid:)`: `GET /v1/Services/{serviceSid}/Channels/{channelSid}/Messages/{sid}`
- `update(serviceSid:channelSid:sid:_:)`: `POST /v1/Services/{serviceSid}/Channels/{channelSid}/Messages/{sid}`
- `delete(serviceSid:channelSid:sid:)`: `DELETE /v1/Services/{serviceSid}/Channels/{channelSid}/Messages/{sid}`
- `list(serviceSid:channelSid:_:)`: `GET /v1/Services/{serviceSid}/Channels/{channelSid}/Messages`
- `create(serviceSid:channelSid:_:)`: `POST /v1/Services/{serviceSid}/Channels/{channelSid}/Messages`

### `TwilioIPMessagingContracts.API.V1.Services.Roles`

- `get(serviceSid:sid:)`: `GET /v1/Services/{serviceSid}/Roles/{sid}`
- `update(serviceSid:sid:_:)`: `POST /v1/Services/{serviceSid}/Roles/{sid}`
- `delete(serviceSid:sid:)`: `DELETE /v1/Services/{serviceSid}/Roles/{sid}`
- `list(serviceSid:_:)`: `GET /v1/Services/{serviceSid}/Roles`
- `create(serviceSid:_:)`: `POST /v1/Services/{serviceSid}/Roles`

### `TwilioIPMessagingContracts.API.V1.Services.Users`

- `list(serviceSid:_:)`: `GET /v1/Services/{serviceSid}/Users`
- `create(serviceSid:_:)`: `POST /v1/Services/{serviceSid}/Users`
- `get(serviceSid:userSid:)`: `GET /v1/Services/{serviceSid}/Users/{userSid}`
- `update(serviceSid:userSid:_:)`: `POST /v1/Services/{serviceSid}/Users/{userSid}`
- `delete(serviceSid:userSid:)`: `DELETE /v1/Services/{serviceSid}/Users/{userSid}`

### `TwilioIPMessagingContracts.API.V1.Services.Users.Channels`

- `list(serviceSid:userSid:_:)`: `GET /v1/Services/{serviceSid}/Users/{userSid}/Channels`

### `TwilioIPMessagingContracts.API.V2.Credentials`

- `list(_:)`: `GET /v2/Credentials`
- `create(_:)`: `POST /v2/Credentials`
- `get(sid:)`: `GET /v2/Credentials/{sid}`
- `update(sid:_:)`: `POST /v2/Credentials/{sid}`
- `delete(sid:)`: `DELETE /v2/Credentials/{sid}`

### `TwilioIPMessagingContracts.API.V2.Services`

- `list(_:)`: `GET /v2/Services`
- `create(_:)`: `POST /v2/Services`
- `get(serviceSid:)`: `GET /v2/Services/{serviceSid}`
- `update(serviceSid:_:)`: `POST /v2/Services/{serviceSid}`
- `delete(serviceSid:)`: `DELETE /v2/Services/{serviceSid}`

### `TwilioIPMessagingContracts.API.V2.Services.Bindings`

- `list(serviceSid:_:)`: `GET /v2/Services/{serviceSid}/Bindings`
- `get(serviceSid:sid:)`: `GET /v2/Services/{serviceSid}/Bindings/{sid}`
- `delete(serviceSid:sid:)`: `DELETE /v2/Services/{serviceSid}/Bindings/{sid}`

### `TwilioIPMessagingContracts.API.V2.Services.Channels`

- `list(serviceSid:_:)`: `GET /v2/Services/{serviceSid}/Channels`
- `create(serviceSid:_:_:)`: `POST /v2/Services/{serviceSid}/Channels`
- `get(serviceSid:channelSid:)`: `GET /v2/Services/{serviceSid}/Channels/{channelSid}`
- `update(serviceSid:channelSid:_:_:)`: `POST /v2/Services/{serviceSid}/Channels/{channelSid}`
- `delete(serviceSid:channelSid:_:)`: `DELETE /v2/Services/{serviceSid}/Channels/{channelSid}`

### `TwilioIPMessagingContracts.API.V2.Services.Channels.Invites`

- `get(serviceSid:channelSid:sid:)`: `GET /v2/Services/{serviceSid}/Channels/{channelSid}/Invites/{sid}`
- `delete(serviceSid:channelSid:sid:)`: `DELETE /v2/Services/{serviceSid}/Channels/{channelSid}/Invites/{sid}`
- `list(serviceSid:channelSid:_:)`: `GET /v2/Services/{serviceSid}/Channels/{channelSid}/Invites`
- `create(serviceSid:channelSid:_:)`: `POST /v2/Services/{serviceSid}/Channels/{channelSid}/Invites`

### `TwilioIPMessagingContracts.API.V2.Services.Channels.Members`

- `get(serviceSid:channelSid:sid:)`: `GET /v2/Services/{serviceSid}/Channels/{channelSid}/Members/{sid}`
- `update(serviceSid:channelSid:sid:_:_:)`: `POST /v2/Services/{serviceSid}/Channels/{channelSid}/Members/{sid}`
- `delete(serviceSid:channelSid:sid:_:)`: `DELETE /v2/Services/{serviceSid}/Channels/{channelSid}/Members/{sid}`
- `list(serviceSid:channelSid:_:)`: `GET /v2/Services/{serviceSid}/Channels/{channelSid}/Members`
- `create(serviceSid:channelSid:_:_:)`: `POST /v2/Services/{serviceSid}/Channels/{channelSid}/Members`

### `TwilioIPMessagingContracts.API.V2.Services.Channels.Messages`

- `get(serviceSid:channelSid:sid:)`: `GET /v2/Services/{serviceSid}/Channels/{channelSid}/Messages/{sid}`
- `update(serviceSid:channelSid:sid:_:_:)`: `POST /v2/Services/{serviceSid}/Channels/{channelSid}/Messages/{sid}`
- `delete(serviceSid:channelSid:sid:_:)`: `DELETE /v2/Services/{serviceSid}/Channels/{channelSid}/Messages/{sid}`
- `list(serviceSid:channelSid:_:)`: `GET /v2/Services/{serviceSid}/Channels/{channelSid}/Messages`
- `create(serviceSid:channelSid:_:_:)`: `POST /v2/Services/{serviceSid}/Channels/{channelSid}/Messages`

### `TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks`

- `list(serviceSid:channelSid:_:)`: `GET /v2/Services/{serviceSid}/Channels/{channelSid}/Webhooks`
- `create(serviceSid:channelSid:_:)`: `POST /v2/Services/{serviceSid}/Channels/{channelSid}/Webhooks`
- `get(serviceSid:channelSid:sid:)`: `GET /v2/Services/{serviceSid}/Channels/{channelSid}/Webhooks/{sid}`
- `update(serviceSid:channelSid:sid:_:)`: `POST /v2/Services/{serviceSid}/Channels/{channelSid}/Webhooks/{sid}`
- `delete(serviceSid:channelSid:sid:)`: `DELETE /v2/Services/{serviceSid}/Channels/{channelSid}/Webhooks/{sid}`

### `TwilioIPMessagingContracts.API.V2.Services.Roles`

- `get(serviceSid:sid:)`: `GET /v2/Services/{serviceSid}/Roles/{sid}`
- `update(serviceSid:sid:_:)`: `POST /v2/Services/{serviceSid}/Roles/{sid}`
- `delete(serviceSid:sid:)`: `DELETE /v2/Services/{serviceSid}/Roles/{sid}`
- `list(serviceSid:_:)`: `GET /v2/Services/{serviceSid}/Roles`
- `create(serviceSid:_:)`: `POST /v2/Services/{serviceSid}/Roles`

### `TwilioIPMessagingContracts.API.V2.Services.Users`

- `list(serviceSid:_:)`: `GET /v2/Services/{serviceSid}/Users`
- `create(serviceSid:_:_:)`: `POST /v2/Services/{serviceSid}/Users`
- `get(serviceSid:userSid:)`: `GET /v2/Services/{serviceSid}/Users/{userSid}`
- `update(serviceSid:userSid:_:_:)`: `POST /v2/Services/{serviceSid}/Users/{userSid}`
- `delete(serviceSid:userSid:)`: `DELETE /v2/Services/{serviceSid}/Users/{userSid}`

### `TwilioIPMessagingContracts.API.V2.Services.Users.Bindings`

- `list(serviceSid:userSid:_:)`: `GET /v2/Services/{serviceSid}/Users/{userSid}/Bindings`
- `get(serviceSid:userSid:sid:)`: `GET /v2/Services/{serviceSid}/Users/{userSid}/Bindings/{sid}`
- `delete(serviceSid:userSid:sid:)`: `DELETE /v2/Services/{serviceSid}/Users/{userSid}/Bindings/{sid}`

### `TwilioIPMessagingContracts.API.V2.Services.Users.Channels`

- `list(serviceSid:userSid:_:)`: `GET /v2/Services/{serviceSid}/Users/{userSid}/Channels`
- `get(serviceSid:userSid:channelSid:)`: `GET /v2/Services/{serviceSid}/Users/{userSid}/Channels/{channelSid}`
- `update(serviceSid:userSid:channelSid:_:)`: `POST /v2/Services/{serviceSid}/Users/{userSid}/Channels/{channelSid}`
- `delete(serviceSid:userSid:channelSid:)`: `DELETE /v2/Services/{serviceSid}/Users/{userSid}/Channels/{channelSid}`

### `TwilioInsightsContracts.API.V1.Conferences`

- `get(conferenceSid:)`: `GET /v1/Conferences/{conferenceSid}`
- `list(_:)`: `GET /v1/Conferences`

### `TwilioInsightsContracts.API.V1.Conferences.Participants`

- `get(conferenceSid:participantSid:_:)`: `GET /v1/Conferences/{conferenceSid}/Participants/{participantSid}`
- `list(conferenceSid:_:)`: `GET /v1/Conferences/{conferenceSid}/Participants`

### `TwilioInsightsContracts.API.V1.Video.Rooms`

- `get(roomSid:)`: `GET /v1/Video/Rooms/{roomSid}`
- `list(_:)`: `GET /v1/Video/Rooms`

### `TwilioInsightsContracts.API.V1.Video.Rooms.Participants`

- `get(roomSid:participantSid:)`: `GET /v1/Video/Rooms/{roomSid}/Participants/{participantSid}`
- `list(roomSid:_:)`: `GET /v1/Video/Rooms/{roomSid}/Participants`

### `TwilioInsightsContracts.API.V1.Voice`

- `get(callSid:)`: `GET /v1/Voice/{callSid}`

### `TwilioInsightsContracts.API.V1.Voice.Annotation`

- `get(callSid:)`: `GET /v1/Voice/{callSid}/Annotation`
- `update(callSid:_:)`: `POST /v1/Voice/{callSid}/Annotation`

### `TwilioInsightsContracts.API.V1.Voice.Events`

- `list(callSid:_:)`: `GET /v1/Voice/{callSid}/Events`

### `TwilioInsightsContracts.API.V1.Voice.Metrics`

- `list(callSid:_:)`: `GET /v1/Voice/{callSid}/Metrics`

### `TwilioInsightsContracts.API.V1.Voice.Settings`

- `get(_:)`: `GET /v1/Voice/Settings`
- `update(_:)`: `POST /v1/Voice/Settings`

### `TwilioInsightsContracts.API.V1.Voice.Summaries`

- `list(_:)`: `GET /v1/Voice/Summaries`

### `TwilioInsightsContracts.API.V1.Voice.Summary`

- `get(callSid:_:)`: `GET /v1/Voice/{callSid}/Summary`

### `TwilioInsightsContracts.API.V2.Voice.Reports`

- `create(_:)`: `POST /v2/Voice/Reports`
- `get(reportId:)`: `GET /v2/Voice/Reports/{reportId}`

### `TwilioInsightsContracts.API.V2.Voice.Reports.PhoneNumbers.Inbound`

- `create(_:)`: `POST /v2/Voice/Reports/PhoneNumbers/Inbound`
- `list(reportId:_:)`: `GET /v2/Voice/Reports/PhoneNumbers/Inbound/{reportId}`

### `TwilioInsightsContracts.API.V2.Voice.Reports.PhoneNumbers.Outbound`

- `create(_:)`: `POST /v2/Voice/Reports/PhoneNumbers/Outbound`
- `list(reportId:_:)`: `GET /v2/Voice/Reports/PhoneNumbers/Outbound/{reportId}`

### `TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings`

- `list(_:)`: `GET /v3/ControlPlane/ConversationInsights/CustomFieldMappings`
- `create(_:)`: `POST /v3/ControlPlane/ConversationInsights/CustomFieldMappings`
- `get(mappingId:)`: `GET /v3/ControlPlane/ConversationInsights/CustomFieldMappings/{mappingId}`
- `update(mappingId:_:_:)`: `PATCH /v3/ControlPlane/ConversationInsights/CustomFieldMappings/{mappingId}`

### `TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappingsCapacity`

- `get()`: `GET /v3/ControlPlane/ConversationInsights/CustomFieldMappingsCapacity`

### `TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.Metadata`

- `get()`: `GET /v3/InsightsDomains/Conversations/Metadata`

### `TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.Query`

- `get(_:)`: `GET /v3/InsightsDomains/Conversations/Query`
- `create(_:_:)`: `POST /v3/InsightsDomains/Conversations/Query`

### `TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs`

- `list(_:)`: `GET /v3/InsightsDomains/Conversations/QueryJobs`
- `create(_:_:)`: `POST /v3/InsightsDomains/Conversations/QueryJobs`
- `get(operationId:)`: `GET /v3/InsightsDomains/Conversations/QueryJobs/{operationId}`
- `delete(operationId:)`: `DELETE /v3/InsightsDomains/Conversations/QueryJobs/{operationId}`

### `TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Results`

- `get(operationId:_:)`: `GET /v3/InsightsDomains/Conversations/QueryJobs/{operationId}/Results`

### `TwilioIntelligenceContracts.API.V2.OperatorTypes`

- `list(_:)`: `GET /v2/OperatorTypes`
- `get(sid:)`: `GET /v2/OperatorTypes/{sid}`

### `TwilioIntelligenceContracts.API.V2.Operators`

- `get(sid:)`: `GET /v2/Operators/{sid}`
- `list(_:)`: `GET /v2/Operators`

### `TwilioIntelligenceContracts.API.V2.Operators.Custom`

- `list(_:)`: `GET /v2/Operators/Custom`
- `create(_:)`: `POST /v2/Operators/Custom`
- `get(sid:)`: `GET /v2/Operators/Custom/{sid}`
- `update(sid:_:_:)`: `POST /v2/Operators/Custom/{sid}`
- `delete(sid:)`: `DELETE /v2/Operators/Custom/{sid}`

### `TwilioIntelligenceContracts.API.V2.Operators.PreBuilt`

- `get(sid:)`: `GET /v2/Operators/PreBuilt/{sid}`
- `list(_:)`: `GET /v2/Operators/PreBuilt`

### `TwilioIntelligenceContracts.API.V2.Services`

- `list(_:)`: `GET /v2/Services`
- `create(_:)`: `POST /v2/Services`
- `get(serviceSid:)`: `GET /v2/Services/{serviceSid}`
- `update(serviceSid:_:_:)`: `POST /v2/Services/{serviceSid}`
- `delete(serviceSid:)`: `DELETE /v2/Services/{serviceSid}`

### `TwilioIntelligenceContracts.API.V2.Services.Operators`

- `create(serviceSid:operatorSid:)`: `POST /v2/Services/{serviceSid}/Operators/{operatorSid}`
- `delete(serviceSid:operatorSid:)`: `DELETE /v2/Services/{serviceSid}/Operators/{operatorSid}`
- `get(serviceSid:)`: `GET /v2/Services/{serviceSid}/Operators`

### `TwilioIntelligenceContracts.API.V2.Transcripts`

- `list(_:)`: `GET /v2/Transcripts`
- `create(_:)`: `POST /v2/Transcripts`
- `get(transcriptSid:)`: `GET /v2/Transcripts/{transcriptSid}`
- `delete(transcriptSid:)`: `DELETE /v2/Transcripts/{transcriptSid}`

### `TwilioIntelligenceContracts.API.V2.Transcripts.Media`

- `get(transcriptSid:_:)`: `GET /v2/Transcripts/{transcriptSid}/Media`

### `TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults`

- `list(transcriptSid:_:)`: `GET /v2/Transcripts/{transcriptSid}/OperatorResults`
- `get(transcriptSid:operatorSid:_:)`: `GET /v2/Transcripts/{transcriptSid}/OperatorResults/{operatorSid}`

### `TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Encrypted`

- `get(transcriptSid:_:)`: `GET /v2/Transcripts/{transcriptSid}/OperatorResults/Encrypted`

### `TwilioIntelligenceContracts.API.V2.Transcripts.Sentences`

- `list(transcriptSid:_:)`: `GET /v2/Transcripts/{transcriptSid}/Sentences`

### `TwilioIntelligenceContracts.API.V2.Transcripts.Sentences.Encrypted`

- `get(transcriptSid:_:)`: `GET /v2/Transcripts/{transcriptSid}/Sentences/Encrypted`

### `TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations`

- `list(_:)`: `GET /v3/ControlPlane/Configurations`
- `create(_:)`: `POST /v3/ControlPlane/Configurations`
- `get(id:)`: `GET /v3/ControlPlane/Configurations/{id}`
- `update(id:_:)`: `PUT /v3/ControlPlane/Configurations/{id}`
- `delete(id:)`: `DELETE /v3/ControlPlane/Configurations/{id}`

### `TwilioIntelligenceContracts.API.V3.ControlPlane.Operators`

- `list(_:)`: `GET /v3/ControlPlane/Operators`
- `create(_:)`: `POST /v3/ControlPlane/Operators`
- `get(id:)`: `GET /v3/ControlPlane/Operators/{id}`
- `update(id:_:_:)`: `PUT /v3/ControlPlane/Operators/{id}`
- `delete(id:)`: `DELETE /v3/ControlPlane/Operators/{id}`

### `TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Versions`

- `list(id:_:)`: `GET /v3/ControlPlane/Operators/{id}/Versions`
- `get(id:version:)`: `GET /v3/ControlPlane/Operators/{id}/Versions/{version}`

### `TwilioIntelligenceContracts.API.V3.Conversations`

- `list(_:)`: `GET /v3/Conversations`
- `get(id:)`: `GET /v3/Conversations/{id}`

### `TwilioIntelligenceContracts.API.V3.OperatorResults`

- `list(_:)`: `GET /v3/OperatorResults`
- `get(operatorResultId:)`: `GET /v3/OperatorResults/{operatorResultId}`
- `delete(operatorResultId:)`: `DELETE /v3/OperatorResults/{operatorResultId}`

### `TwilioIntelligenceContracts.API.V3.RuleExecutions`

- `create(_:)`: `POST /v3/RuleExecutions`

### `TwilioKnowledgeContracts.API.V1.Knowledge`

- `list(_:)`: `GET /v1/Knowledge`
- `create(_:)`: `POST /v1/Knowledge`
- `get(id:)`: `GET /v1/Knowledge/{id}`
- `update(id:_:)`: `PUT /v1/Knowledge/{id}`
- `delete(id:)`: `DELETE /v1/Knowledge/{id}`

### `TwilioKnowledgeContracts.API.V1.Knowledge.Chunks`

- `list(id:_:)`: `GET /v1/Knowledge/{id}/Chunks`

### `TwilioKnowledgeContracts.API.V1.Knowledge.Status`

- `get(id:)`: `GET /v1/Knowledge/{id}/Status`

### `TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases`

- `list(_:)`: `GET /v2/ControlPlane/KnowledgeBases`
- `create(_:)`: `POST /v2/ControlPlane/KnowledgeBases`
- `get(kbId:)`: `GET /v2/ControlPlane/KnowledgeBases/{kbId}`
- `update(kbId:_:_:)`: `PATCH /v2/ControlPlane/KnowledgeBases/{kbId}`
- `delete(kbId:)`: `DELETE /v2/ControlPlane/KnowledgeBases/{kbId}`

### `TwilioKnowledgeContracts.API.V2.ControlPlane.Operations`

- `get(operationId:)`: `GET /v2/ControlPlane/Operations/{operationId}`

### `TwilioKnowledgeContracts.API.V2.KnowledgeBases`

- `search(kbId:_:)`: `POST /v2/KnowledgeBases/{kbId}/Search`

### `TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge`

- `list(kbId:_:)`: `GET /v2/KnowledgeBases/{kbId}/Knowledge`
- `create(kbId:_:)`: `POST /v2/KnowledgeBases/{kbId}/Knowledge`
- `get(kbId:knowledgeId:)`: `GET /v2/KnowledgeBases/{kbId}/Knowledge/{knowledgeId}`
- `update(kbId:knowledgeId:_:_:)`: `PATCH /v2/KnowledgeBases/{kbId}/Knowledge/{knowledgeId}`
- `delete(kbId:knowledgeId:)`: `DELETE /v2/KnowledgeBases/{kbId}/Knowledge/{knowledgeId}`

### `TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Chunks`

- `list(kbId:knowledgeId:_:)`: `GET /v2/KnowledgeBases/{kbId}/Knowledge/{knowledgeId}/Chunks`

### `TwilioLookupsContracts.API.V1.PhoneNumbers`

- `get(phoneNumber:_:)`: `GET /v1/PhoneNumbers/{phoneNumber}`

### `TwilioLookupsContracts.API.V2.Batch.Query`

- `create(_:)`: `POST /v2/batch/query`

### `TwilioLookupsContracts.API.V2.Jobs`

- `list(_:)`: `GET /v2/Jobs`
- `create(_:)`: `POST /v2/Jobs`
- `get(jobSid:)`: `GET /v2/Jobs/{jobSid}`

### `TwilioLookupsContracts.API.V2.Jobs.Stop`

- `update(jobSid:)`: `PATCH /v2/Jobs/{jobSid}/stop`

### `TwilioLookupsContracts.API.V2.PhoneNumbers`

- `get(phoneNumber:_:)`: `GET /v2/PhoneNumbers/{phoneNumber}`

### `TwilioLookupsContracts.API.V2.PhoneNumbers.Overrides`

- `get(phoneNumber:field:)`: `GET /v2/PhoneNumbers/{phoneNumber}/Overrides/{field}`
- `create(phoneNumber:field:_:)`: `POST /v2/PhoneNumbers/{phoneNumber}/Overrides/{field}`
- `update(phoneNumber:field:_:)`: `PUT /v2/PhoneNumbers/{phoneNumber}/Overrides/{field}`
- `delete(phoneNumber:field:)`: `DELETE /v2/PhoneNumbers/{phoneNumber}/Overrides/{field}`

### `TwilioLookupsContracts.API.V2.RateLimits`

- `get(_:)`: `GET /v2/RateLimits`

### `TwilioLookupsContracts.API.V2.RateLimits.Fields.Bucket`

- `get(field:bucket:)`: `GET /v2/RateLimits/Fields/{field}/Bucket/{bucket}`
- `update(field:bucket:_:)`: `PUT /v2/RateLimits/Fields/{field}/Bucket/{bucket}`
- `delete(field:bucket:)`: `DELETE /v2/RateLimits/Fields/{field}/Bucket/{bucket}`

### `TwilioMarketplaceContracts.API.V1.AvailableAddOns`

- `list(_:)`: `GET /v1/AvailableAddOns`
- `get(availableAddOnSid:)`: `GET /v1/AvailableAddOns/{availableAddOnSid}`

### `TwilioMarketplaceContracts.API.V1.AvailableAddOns.Extensions`

- `list(availableAddOnSid:_:)`: `GET /v1/AvailableAddOns/{availableAddOnSid}/Extensions`
- `get(availableAddOnSid:sid:)`: `GET /v1/AvailableAddOns/{availableAddOnSid}/Extensions/{sid}`

### `TwilioMarketplaceContracts.API.V1.InstalledAddOns`

- `list(_:)`: `GET /v1/InstalledAddOns`
- `create(_:)`: `POST /v1/InstalledAddOns`
- `usage(installedAddOnSid:_:)`: `POST /v1/InstalledAddOns/{installedAddOnSid}/Usage`
- `get(installedAddOnSid:)`: `GET /v1/InstalledAddOns/{installedAddOnSid}`
- `update(installedAddOnSid:_:)`: `POST /v1/InstalledAddOns/{installedAddOnSid}`
- `delete(installedAddOnSid:)`: `DELETE /v1/InstalledAddOns/{installedAddOnSid}`

### `TwilioMarketplaceContracts.API.V1.InstalledAddOns.Extensions`

- `list(installedAddOnSid:_:)`: `GET /v1/InstalledAddOns/{installedAddOnSid}/Extensions`
- `get(installedAddOnSid:sid:)`: `GET /v1/InstalledAddOns/{installedAddOnSid}/Extensions/{sid}`
- `update(installedAddOnSid:sid:_:)`: `POST /v1/InstalledAddOns/{installedAddOnSid}/Extensions/{sid}`

### `TwilioMarketplaceContracts.API.V1.Listing`

- `get(sid:)`: `GET /v1/Listing/{sid}`
- `update(sid:_:)`: `POST /v1/Listing/{sid}`

### `TwilioMarketplaceContracts.API.V1.Listings`

- `get()`: `GET /v1/Listings`
- `create(_:)`: `POST /v1/Listings`

### `TwilioMarketplaceContracts.API.V1.ReferralConversion`

- `create(_:)`: `POST /v1/ReferralConversion`

### `TwilioMemoryContracts.API.V1.ControlPlane.Operations`

- `get(operationId:)`: `GET /v1/ControlPlane/Operations/{operationId}`

### `TwilioMemoryContracts.API.V1.ControlPlane.Stores`

- `list(_:)`: `GET /v1/ControlPlane/Stores`
- `create(_:)`: `POST /v1/ControlPlane/Stores`
- `get(storeId:)`: `GET /v1/ControlPlane/Stores/{storeId}`
- `update(storeId:_:_:)`: `PATCH /v1/ControlPlane/Stores/{storeId}`
- `delete(storeId:)`: `DELETE /v1/ControlPlane/Stores/{storeId}`

### `TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings`

- `list(storeId:_:)`: `GET /v1/ControlPlane/Stores/{storeId}/DataMappings`
- `create(storeId:_:)`: `POST /v1/ControlPlane/Stores/{storeId}/DataMappings`
- `get(storeId:dataMappingId:)`: `GET /v1/ControlPlane/Stores/{storeId}/DataMappings/{dataMappingId}`
- `update(storeId:dataMappingId:_:_:)`: `PATCH /v1/ControlPlane/Stores/{storeId}/DataMappings/{dataMappingId}`
- `delete(storeId:dataMappingId:)`: `DELETE /v1/ControlPlane/Stores/{storeId}/DataMappings/{dataMappingId}`

### `TwilioMemoryContracts.API.V1.ControlPlane.Stores.IdentityResolutionSettings`

- `get(storeId:)`: `GET /v1/ControlPlane/Stores/{storeId}/IdentityResolutionSettings`
- `update(storeId:_:_:)`: `PUT /v1/ControlPlane/Stores/{storeId}/IdentityResolutionSettings`

### `TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups`

- `list(storeId:_:)`: `GET /v1/ControlPlane/Stores/{storeId}/TraitGroups`
- `create(storeId:_:)`: `POST /v1/ControlPlane/Stores/{storeId}/TraitGroups`
- `get(storeId:traitGroupName:_:)`: `GET /v1/ControlPlane/Stores/{storeId}/TraitGroups/{traitGroupName}`
- `update(storeId:traitGroupName:_:_:)`: `PATCH /v1/ControlPlane/Stores/{storeId}/TraitGroups/{traitGroupName}`
- `delete(storeId:traitGroupName:)`: `DELETE /v1/ControlPlane/Stores/{storeId}/TraitGroups/{traitGroupName}`

### `TwilioMemoryContracts.API.V1.Stores.Profiles`

- `get(storeId:profileId:_:)`: `GET /v1/Stores/{storeId}/Profiles/{profileId}`
- `update(storeId:profileId:_:)`: `PATCH /v1/Stores/{storeId}/Profiles/{profileId}`
- `delete(storeId:profileId:)`: `DELETE /v1/Stores/{storeId}/Profiles/{profileId}`
- `recall(storeId:profileId:_:_:)`: `POST /v1/Stores/{storeId}/Profiles/{profileId}/Recall`
- `list(storeId:_:)`: `GET /v1/Stores/{storeId}/Profiles`
- `create(storeId:_:)`: `POST /v1/Stores/{storeId}/Profiles`

### `TwilioMemoryContracts.API.V1.Stores.Profiles.Bulk`

- `update(storeId:_:)`: `PUT /v1/Stores/{storeId}/Profiles/Bulk`

### `TwilioMemoryContracts.API.V1.Stores.Profiles.ConversationSummaries`

- `list(storeId:profileId:_:_:)`: `GET /v1/Stores/{storeId}/Profiles/{profileId}/ConversationSummaries`
- `create(storeId:profileId:_:_:)`: `POST /v1/Stores/{storeId}/Profiles/{profileId}/ConversationSummaries`
- `get(storeId:profileId:summaryId:)`: `GET /v1/Stores/{storeId}/Profiles/{profileId}/ConversationSummaries/{summaryId}`
- `update(storeId:profileId:summaryId:_:)`: `PATCH /v1/Stores/{storeId}/Profiles/{profileId}/ConversationSummaries/{summaryId}`
- `delete(storeId:profileId:summaryId:)`: `DELETE /v1/Stores/{storeId}/Profiles/{profileId}/ConversationSummaries/{summaryId}`

### `TwilioMemoryContracts.API.V1.Stores.Profiles.Identifiers`

- `list(storeId:profileId:)`: `GET /v1/Stores/{storeId}/Profiles/{profileId}/Identifiers`
- `create(storeId:profileId:_:)`: `POST /v1/Stores/{storeId}/Profiles/{profileId}/Identifiers`
- `get(storeId:profileId:idType:)`: `GET /v1/Stores/{storeId}/Profiles/{profileId}/Identifiers/{idType}`
- `update(storeId:profileId:idType:_:)`: `PATCH /v1/Stores/{storeId}/Profiles/{profileId}/Identifiers/{idType}`
- `delete(storeId:profileId:idType:_:)`: `DELETE /v1/Stores/{storeId}/Profiles/{profileId}/Identifiers/{idType}`

### `TwilioMemoryContracts.API.V1.Stores.Profiles.Imports`

- `list(storeId:_:)`: `GET /v1/Stores/{storeId}/Profiles/Imports`
- `create(storeId:_:)`: `POST /v1/Stores/{storeId}/Profiles/Imports`
- `get(storeId:importId:)`: `GET /v1/Stores/{storeId}/Profiles/Imports/{importId}`

### `TwilioMemoryContracts.API.V1.Stores.Profiles.Lookup`

- `create(storeId:_:)`: `POST /v1/Stores/{storeId}/Profiles/Lookup`

### `TwilioMemoryContracts.API.V1.Stores.Profiles.Observations`

- `list(storeId:profileId:_:_:)`: `GET /v1/Stores/{storeId}/Profiles/{profileId}/Observations`
- `create(storeId:profileId:_:_:)`: `POST /v1/Stores/{storeId}/Profiles/{profileId}/Observations`
- `get(storeId:profileId:observationId:)`: `GET /v1/Stores/{storeId}/Profiles/{profileId}/Observations/{observationId}`
- `update(storeId:profileId:observationId:_:)`: `PATCH /v1/Stores/{storeId}/Profiles/{profileId}/Observations/{observationId}`
- `delete(storeId:profileId:observationId:)`: `DELETE /v1/Stores/{storeId}/Profiles/{profileId}/Observations/{observationId}`

### `TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Revisions`

- `list(storeId:profileId:observationId:_:_:)`: `GET /v1/Stores/{storeId}/Profiles/{profileId}/Observations/{observationId}/Revisions`

### `TwilioMemoryContracts.API.V1.Stores.Profiles.Traits`

- `list(storeId:profileId:_:)`: `GET /v1/Stores/{storeId}/Profiles/{profileId}/Traits`

### `TwilioMessagingContracts.API.V1.A2p.BrandRegistrations`

- `smsOtp(brandRegistrationSid:)`: `POST /v1/a2p/BrandRegistrations/{brandRegistrationSid}/SmsOtp`
- `list(_:)`: `GET /v1/a2p/BrandRegistrations`
- `create(_:)`: `POST /v1/a2p/BrandRegistrations`
- `get(brandRegistrationSid:)`: `GET /v1/a2p/BrandRegistrations/{brandRegistrationSid}`
- `update(brandRegistrationSid:)`: `POST /v1/a2p/BrandRegistrations/{brandRegistrationSid}`

### `TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Vettings`

- `list(brandRegistrationSid:_:)`: `GET /v1/a2p/BrandRegistrations/{brandRegistrationSid}/Vettings`
- `create(brandRegistrationSid:_:)`: `POST /v1/a2p/BrandRegistrations/{brandRegistrationSid}/Vettings`
- `get(brandRegistrationSid:brandVettingSid:)`: `GET /v1/a2p/BrandRegistrations/{brandRegistrationSid}/Vettings/{brandVettingSid}`

### `TwilioMessagingContracts.API.V1.Deactivations`

- `get(_:)`: `GET /v1/Deactivations`

### `TwilioMessagingContracts.API.V1.LinkShortening.Domains`

- `requestManagedCert(domainSid:)`: `POST /v1/LinkShortening/Domains/{domainSid}/RequestManagedCert`

### `TwilioMessagingContracts.API.V1.LinkShortening.Domains.Certificate`

- `get(domainSid:)`: `GET /v1/LinkShortening/Domains/{domainSid}/Certificate`
- `update(domainSid:_:)`: `POST /v1/LinkShortening/Domains/{domainSid}/Certificate`
- `delete(domainSid:)`: `DELETE /v1/LinkShortening/Domains/{domainSid}/Certificate`

### `TwilioMessagingContracts.API.V1.LinkShortening.Domains.Config`

- `get(domainSid:)`: `GET /v1/LinkShortening/Domains/{domainSid}/Config`
- `update(domainSid:_:)`: `POST /v1/LinkShortening/Domains/{domainSid}/Config`

### `TwilioMessagingContracts.API.V1.LinkShortening.Domains.MessagingServices`

- `create(domainSid:messagingServiceSid:)`: `POST /v1/LinkShortening/Domains/{domainSid}/MessagingServices/{messagingServiceSid}`
- `delete(domainSid:messagingServiceSid:)`: `DELETE /v1/LinkShortening/Domains/{domainSid}/MessagingServices/{messagingServiceSid}`

### `TwilioMessagingContracts.API.V1.LinkShortening.Domains.ValidateDns`

- `get(domainSid:)`: `GET /v1/LinkShortening/Domains/{domainSid}/ValidateDns`

### `TwilioMessagingContracts.API.V1.LinkShortening.MessagingService.DomainConfig`

- `get(messagingServiceSid:)`: `GET /v1/LinkShortening/MessagingService/{messagingServiceSid}/DomainConfig`

### `TwilioMessagingContracts.API.V1.LinkShortening.MessagingServices.Domain`

- `get(messagingServiceSid:)`: `GET /v1/LinkShortening/MessagingServices/{messagingServiceSid}/Domain`

### `TwilioMessagingContracts.API.V1.Services`

- `list(_:)`: `GET /v1/Services`
- `create(_:)`: `POST /v1/Services`
- `get(serviceSid:)`: `GET /v1/Services/{serviceSid}`
- `update(serviceSid:_:)`: `POST /v1/Services/{serviceSid}`
- `delete(serviceSid:)`: `DELETE /v1/Services/{serviceSid}`

### `TwilioMessagingContracts.API.V1.Services.AlphaSenders`

- `list(serviceSid:_:)`: `GET /v1/Services/{serviceSid}/AlphaSenders`
- `create(serviceSid:_:)`: `POST /v1/Services/{serviceSid}/AlphaSenders`
- `get(serviceSid:sid:)`: `GET /v1/Services/{serviceSid}/AlphaSenders/{sid}`
- `delete(serviceSid:sid:)`: `DELETE /v1/Services/{serviceSid}/AlphaSenders/{sid}`

### `TwilioMessagingContracts.API.V1.Services.ChannelSenders`

- `list(serviceSid:_:)`: `GET /v1/Services/{serviceSid}/ChannelSenders`
- `create(serviceSid:_:)`: `POST /v1/Services/{serviceSid}/ChannelSenders`
- `get(serviceSid:sid:)`: `GET /v1/Services/{serviceSid}/ChannelSenders/{sid}`
- `delete(serviceSid:sid:)`: `DELETE /v1/Services/{serviceSid}/ChannelSenders/{sid}`

### `TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p`

- `list(serviceSid:_:_:)`: `GET /v1/Services/{serviceSid}/Compliance/Usa2p`
- `create(serviceSid:_:_:)`: `POST /v1/Services/{serviceSid}/Compliance/Usa2p`
- `get(serviceSid:sid:_:)`: `GET /v1/Services/{serviceSid}/Compliance/Usa2p/{sid}`
- `update(serviceSid:sid:_:_:)`: `POST /v1/Services/{serviceSid}/Compliance/Usa2p/{sid}`
- `delete(serviceSid:sid:)`: `DELETE /v1/Services/{serviceSid}/Compliance/Usa2p/{sid}`

### `TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Usecases`

- `get(serviceSid:_:)`: `GET /v1/Services/{serviceSid}/Compliance/Usa2p/Usecases`

### `TwilioMessagingContracts.API.V1.Services.DestinationAlphaSenders`

- `list(serviceSid:_:)`: `GET /v1/Services/{serviceSid}/DestinationAlphaSenders`
- `create(serviceSid:_:)`: `POST /v1/Services/{serviceSid}/DestinationAlphaSenders`
- `get(serviceSid:sid:)`: `GET /v1/Services/{serviceSid}/DestinationAlphaSenders/{sid}`
- `delete(serviceSid:sid:)`: `DELETE /v1/Services/{serviceSid}/DestinationAlphaSenders/{sid}`

### `TwilioMessagingContracts.API.V1.Services.PhoneNumbers`

- `list(serviceSid:_:)`: `GET /v1/Services/{serviceSid}/PhoneNumbers`
- `create(serviceSid:_:)`: `POST /v1/Services/{serviceSid}/PhoneNumbers`
- `get(serviceSid:sid:)`: `GET /v1/Services/{serviceSid}/PhoneNumbers/{sid}`
- `delete(serviceSid:sid:)`: `DELETE /v1/Services/{serviceSid}/PhoneNumbers/{sid}`

### `TwilioMessagingContracts.API.V1.Services.PreregisteredUsa2p`

- `create(_:)`: `POST /v1/Services/PreregisteredUsa2p`

### `TwilioMessagingContracts.API.V1.Services.ShortCodes`

- `list(serviceSid:_:)`: `GET /v1/Services/{serviceSid}/ShortCodes`
- `create(serviceSid:_:)`: `POST /v1/Services/{serviceSid}/ShortCodes`
- `get(serviceSid:sid:)`: `GET /v1/Services/{serviceSid}/ShortCodes/{sid}`
- `delete(serviceSid:sid:)`: `DELETE /v1/Services/{serviceSid}/ShortCodes/{sid}`

### `TwilioMessagingContracts.API.V1.Services.Usecases`

- `get()`: `GET /v1/Services/Usecases`

### `TwilioMessagingContracts.API.V1.Tollfree.Verifications`

- `get(sid:)`: `GET /v1/Tollfree/Verifications/{sid}`
- `update(sid:_:)`: `POST /v1/Tollfree/Verifications/{sid}`
- `delete(sid:)`: `DELETE /v1/Tollfree/Verifications/{sid}`
- `list(_:)`: `GET /v1/Tollfree/Verifications`
- `create(_:)`: `POST /v1/Tollfree/Verifications`

### `TwilioMessagingContracts.API.V2.Channels.Senders`

- `list(_:)`: `GET /v2/Channels/Senders`
- `create(_:)`: `POST /v2/Channels/Senders`
- `get(sid:)`: `GET /v2/Channels/Senders/{sid}`
- `update(sid:_:)`: `POST /v2/Channels/Senders/{sid}`
- `delete(sid:)`: `DELETE /v2/Channels/Senders/{sid}`

### `TwilioMessagingContracts.API.V2.Indicators.Typing`

- `create(_:)`: `POST /v2/Indicators/Typing.json`

### `TwilioMessagingContracts.API.V2.LinkShortening.Domains.Certificate`

- `get(domainSid:)`: `GET /v2/LinkShortening/Domains/{domainSid}/Certificate`

### `TwilioMessagingContracts.API.V3.Indicators.Typing`

- `create(_:)`: `POST /v3/Indicators/Typing.json`

### `TwilioMessagingContracts.API.V3.MessageCostEstimate`

- `get(_:)`: `GET /v3/MessageCostEstimate`

### `TwilioMonitorContracts.API.V1.Alerts`

- `get(sid:)`: `GET /v1/Alerts/{sid}`
- `list(_:)`: `GET /v1/Alerts`

### `TwilioMonitorContracts.API.V1.Events`

- `get(sid:)`: `GET /v1/Events/{sid}`
- `list(_:)`: `GET /v1/Events`

### `TwilioMonitorContracts.API.V2.Alarms`

- `list(_:)`: `GET /v2/Alarms`
- `create(_:)`: `POST /v2/Alarms`
- `get(sid:)`: `GET /v2/Alarms/{sid}`
- `update(sid:_:)`: `PUT /v2/Alarms/{sid}`
- `delete(sid:)`: `DELETE /v2/Alarms/{sid}`

### `TwilioMonitorContracts.API.V2.Alarms.Status`

- `update(sid:_:)`: `PUT /v2/Alarms/{sid}/status`

### `TwilioNotifyContracts.API.V1.Credentials`

- `list(_:)`: `GET /v1/Credentials`
- `create(_:)`: `POST /v1/Credentials`
- `get(sid:)`: `GET /v1/Credentials/{sid}`
- `update(sid:_:)`: `POST /v1/Credentials/{sid}`
- `delete(sid:)`: `DELETE /v1/Credentials/{sid}`

### `TwilioNotifyContracts.API.V1.Services`

- `createNotification(serviceSid:_:)`: `POST /v1/Services/{serviceSid}/Notifications`
- `list(_:)`: `GET /v1/Services`
- `create(_:)`: `POST /v1/Services`
- `get(serviceSid:)`: `GET /v1/Services/{serviceSid}`
- `update(serviceSid:_:)`: `POST /v1/Services/{serviceSid}`
- `delete(serviceSid:)`: `DELETE /v1/Services/{serviceSid}`

### `TwilioNotifyContracts.API.V1.Services.Bindings`

- `get(serviceSid:sid:)`: `GET /v1/Services/{serviceSid}/Bindings/{sid}`
- `delete(serviceSid:sid:)`: `DELETE /v1/Services/{serviceSid}/Bindings/{sid}`
- `list(serviceSid:_:)`: `GET /v1/Services/{serviceSid}/Bindings`
- `create(serviceSid:_:)`: `POST /v1/Services/{serviceSid}/Bindings`

### `TwilioNumbersContracts.API.V1.CallerIds.SmsVerificationChecks`

- `create(_:)`: `POST /v1/CallerIds/SmsVerificationChecks`

### `TwilioNumbersContracts.API.V1.CallerIds.SmsVerifications`

- `create(_:)`: `POST /v1/CallerIds/SmsVerifications`

### `TwilioNumbersContracts.API.V1.CallerIds.VoiceVerifications`

- `create(_:)`: `POST /v1/CallerIds/VoiceVerifications`

### `TwilioNumbersContracts.API.V1.HostedNumber.Eligibility`

- `create(_:)`: `POST /v1/HostedNumber/Eligibility`

### `TwilioNumbersContracts.API.V1.HostedNumber.Eligibility.Bulk`

- `create(_:)`: `POST /v1/HostedNumber/Eligibility/Bulk`
- `get(requestId:)`: `GET /v1/HostedNumber/Eligibility/Bulk/{requestId}`

### `TwilioNumbersContracts.API.V1.Porting.Configuration.Webhook`

- `get()`: `GET /v1/Porting/Configuration/Webhook`
- `create(_:)`: `POST /v1/Porting/Configuration/Webhook`
- `delete(webhookType:)`: `DELETE /v1/Porting/Configuration/Webhook/{webhookType}`

### `TwilioNumbersContracts.API.V1.Porting.PortIn`

- `create(_:)`: `POST /v1/Porting/PortIn`
- `get(portInRequestSid:)`: `GET /v1/Porting/PortIn/{portInRequestSid}`
- `delete(portInRequestSid:)`: `DELETE /v1/Porting/PortIn/{portInRequestSid}`

### `TwilioNumbersContracts.API.V1.Porting.PortIn.PhoneNumber`

- `get(portInRequestSid:phoneNumberSid:)`: `GET /v1/Porting/PortIn/{portInRequestSid}/PhoneNumber/{phoneNumberSid}`
- `delete(portInRequestSid:phoneNumberSid:)`: `DELETE /v1/Porting/PortIn/{portInRequestSid}/PhoneNumber/{phoneNumberSid}`

### `TwilioNumbersContracts.API.V1.Porting.PortIn.PortInRequests`

- `list(_:)`: `GET /v1/Porting/PortIn/PortInRequests`

### `TwilioNumbersContracts.API.V1.Porting.Portability.PhoneNumber`

- `get(phoneNumber:_:)`: `GET /v1/Porting/Portability/PhoneNumber/{phoneNumber}`

### `TwilioNumbersContracts.API.V1.SenderIdRegistrations`

- `create(_:)`: `POST /v1/SenderIdRegistrations`
- `createEmbeddedSession(bundleSid:_:)`: `POST /v1/SenderIdRegistrations/{bundleSid}/EmbeddedSessions`

### `TwilioNumbersContracts.API.V1.SigningRequest.Configuration`

- `list(_:)`: `GET /v1/SigningRequest/Configuration`
- `create(_:)`: `POST /v1/SigningRequest/Configuration`

### `TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments`

- `list(_:)`: `GET /v2/HostedNumber/AuthorizationDocuments`
- `create(_:)`: `POST /v2/HostedNumber/AuthorizationDocuments`
- `get(signingDocumentSid:)`: `GET /v2/HostedNumber/AuthorizationDocuments/{signingDocumentSid}`
- `delete(signingDocumentSid:)`: `DELETE /v2/HostedNumber/AuthorizationDocuments/{signingDocumentSid}`

### `TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.DependentHostedNumberOrders`

- `list(signingDocumentSid:_:)`: `GET /v2/HostedNumber/AuthorizationDocuments/{signingDocumentSid}/DependentHostedNumberOrders`

### `TwilioNumbersContracts.API.V2.HostedNumber.Orders`

- `get(sid:)`: `GET /v2/HostedNumber/Orders/{sid}`
- `update(sid:_:)`: `POST /v2/HostedNumber/Orders/{sid}`
- `delete(sid:)`: `DELETE /v2/HostedNumber/Orders/{sid}`
- `list(_:)`: `GET /v2/HostedNumber/Orders`
- `create(_:)`: `POST /v2/HostedNumber/Orders`

### `TwilioNumbersContracts.API.V2.HostedNumber.Orders.Bulk`

- `get(bulkHostingSid:_:)`: `GET /v2/HostedNumber/Orders/Bulk/{bulkHostingSid}`
- `create(_:)`: `POST /v2/HostedNumber/Orders/Bulk`

### `TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles`

- `list(_:)`: `GET /v2/RegulatoryCompliance/Bundles`
- `create(_:)`: `POST /v2/RegulatoryCompliance/Bundles`
- `createClone(bundleSid:_:)`: `POST /v2/RegulatoryCompliance/Bundles/{bundleSid}/Clones`
- `replaceItems(bundleSid:_:)`: `POST /v2/RegulatoryCompliance/Bundles/{bundleSid}/ReplaceItems`
- `get(bundleSid:)`: `GET /v2/RegulatoryCompliance/Bundles/{bundleSid}`
- `update(bundleSid:_:)`: `POST /v2/RegulatoryCompliance/Bundles/{bundleSid}`
- `delete(bundleSid:)`: `DELETE /v2/RegulatoryCompliance/Bundles/{bundleSid}`

### `TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Copies`

- `list(bundleSid:_:)`: `GET /v2/RegulatoryCompliance/Bundles/{bundleSid}/Copies`
- `create(bundleSid:_:)`: `POST /v2/RegulatoryCompliance/Bundles/{bundleSid}/Copies`

### `TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Evaluations`

- `list(bundleSid:_:)`: `GET /v2/RegulatoryCompliance/Bundles/{bundleSid}/Evaluations`
- `create(bundleSid:)`: `POST /v2/RegulatoryCompliance/Bundles/{bundleSid}/Evaluations`
- `get(bundleSid:sid:)`: `GET /v2/RegulatoryCompliance/Bundles/{bundleSid}/Evaluations/{sid}`

### `TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.ItemAssignments`

- `list(bundleSid:_:)`: `GET /v2/RegulatoryCompliance/Bundles/{bundleSid}/ItemAssignments`
- `create(bundleSid:_:)`: `POST /v2/RegulatoryCompliance/Bundles/{bundleSid}/ItemAssignments`
- `get(bundleSid:sid:)`: `GET /v2/RegulatoryCompliance/Bundles/{bundleSid}/ItemAssignments/{sid}`
- `delete(bundleSid:sid:)`: `DELETE /v2/RegulatoryCompliance/Bundles/{bundleSid}/ItemAssignments/{sid}`

### `TwilioNumbersContracts.API.V2.RegulatoryCompliance.EndUserTypes`

- `list(_:)`: `GET /v2/RegulatoryCompliance/EndUserTypes`
- `get(sid:)`: `GET /v2/RegulatoryCompliance/EndUserTypes/{sid}`

### `TwilioNumbersContracts.API.V2.RegulatoryCompliance.EndUsers`

- `list(_:)`: `GET /v2/RegulatoryCompliance/EndUsers`
- `create(_:)`: `POST /v2/RegulatoryCompliance/EndUsers`
- `get(sid:)`: `GET /v2/RegulatoryCompliance/EndUsers/{sid}`
- `update(sid:_:)`: `POST /v2/RegulatoryCompliance/EndUsers/{sid}`
- `delete(sid:)`: `DELETE /v2/RegulatoryCompliance/EndUsers/{sid}`

### `TwilioNumbersContracts.API.V2.RegulatoryCompliance.Regulations`

- `list(_:)`: `GET /v2/RegulatoryCompliance/Regulations`
- `get(sid:_:)`: `GET /v2/RegulatoryCompliance/Regulations/{sid}`

### `TwilioNumbersContracts.API.V2.RegulatoryCompliance.SupportingDocumentTypes`

- `list(_:)`: `GET /v2/RegulatoryCompliance/SupportingDocumentTypes`
- `get(sid:)`: `GET /v2/RegulatoryCompliance/SupportingDocumentTypes/{sid}`

### `TwilioNumbersContracts.API.V2.RegulatoryCompliance.SupportingDocuments`

- `list(_:)`: `GET /v2/RegulatoryCompliance/SupportingDocuments`
- `create(_:)`: `POST /v2/RegulatoryCompliance/SupportingDocuments`
- `get(sid:)`: `GET /v2/RegulatoryCompliance/SupportingDocuments/{sid}`
- `update(sid:_:)`: `POST /v2/RegulatoryCompliance/SupportingDocuments/{sid}`
- `delete(sid:)`: `DELETE /v2/RegulatoryCompliance/SupportingDocuments/{sid}`

### `TwilioNumbersContracts.API.V2.ShortCodes.Applications`

- `list(_:)`: `GET /v2/ShortCodes/Applications`
- `create(_:)`: `POST /v2/ShortCodes/Applications`
- `get(sid:)`: `GET /v2/ShortCodes/Applications/{sid}`

### `TwilioOAuthContracts.API.V1.Authorize`

- `get(_:)`: `GET /v1/authorize`

### `TwilioOAuthContracts.API.V1.Token`

- `create(_:)`: `POST /v1/token`

### `TwilioOAuthContracts.API.V2.Authorize`

- `get(_:)`: `GET /v2/authorize`

### `TwilioOAuthContracts.API.V2.Token`

- `create(_:_:)`: `POST /v2/token`

### `TwilioOrganizationsContracts.API.Organizations.Accounts`

- `list(organizationSid:_:)`: `GET /Organizations/{organizationSid}/Accounts`
- `get(organizationSid:accountSid:)`: `GET /Organizations/{organizationSid}/Accounts/{accountSid}`

### `TwilioOrganizationsContracts.API.Organizations.RoleAssignments`

- `list(organizationSid:_:)`: `GET /Organizations/{organizationSid}/RoleAssignments`
- `create(organizationSid:_:)`: `POST /Organizations/{organizationSid}/RoleAssignments`
- `delete(organizationSid:roleAssignmentSid:)`: `DELETE /Organizations/{organizationSid}/RoleAssignments/{roleAssignmentSid}`

### `TwilioOrganizationsContracts.API.Organizations.Scim.Users`

- `list(organizationSid:_:)`: `GET /Organizations/{organizationSid}/scim/Users`
- `create(organizationSid:_:)`: `POST /Organizations/{organizationSid}/scim/Users`
- `get(organizationSid:userSid:)`: `GET /Organizations/{organizationSid}/scim/Users/{userSid}`
- `update(organizationSid:userSid:_:_:)`: `PUT /Organizations/{organizationSid}/scim/Users/{userSid}`
- `patch(organizationSid:userSid:_:_:)`: `PATCH /Organizations/{organizationSid}/scim/Users/{userSid}`
- `delete(organizationSid:userSid:)`: `DELETE /Organizations/{organizationSid}/scim/Users/{userSid}`

### `TwilioOrganizationsContracts.API.V1.Authorize`

- `get(_:)`: `GET /v1/authorize`

### `TwilioOrganizationsContracts.API.V1.Token`

- `create(_:)`: `POST /v1/token`

### `TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments`

- `list(_:)`: `GET /HostedNumbers/AuthorizationDocuments`
- `create(_:)`: `POST /HostedNumbers/AuthorizationDocuments`
- `get(signingDocumentSid:)`: `GET /HostedNumbers/AuthorizationDocuments/{signingDocumentSid}`
- `update(signingDocumentSid:_:)`: `POST /HostedNumbers/AuthorizationDocuments/{signingDocumentSid}`
- `delete(signingDocumentSid:)`: `DELETE /HostedNumbers/AuthorizationDocuments/{signingDocumentSid}`

### `TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.DependentHostedNumberOrders`

- `list(signingDocumentSid:_:)`: `GET /HostedNumbers/AuthorizationDocuments/{signingDocumentSid}/DependentHostedNumberOrders`

### `TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders`

- `get(sid:)`: `GET /HostedNumbers/HostedNumberOrders/{sid}`
- `update(sid:_:)`: `POST /HostedNumbers/HostedNumberOrders/{sid}`
- `delete(sid:)`: `DELETE /HostedNumbers/HostedNumberOrders/{sid}`
- `list(_:)`: `GET /HostedNumbers/HostedNumberOrders`
- `create(_:)`: `POST /HostedNumbers/HostedNumberOrders`

### `TwilioPreviewContracts.API.Marketplace.AvailableAddOns`

- `list(_:)`: `GET /marketplace/AvailableAddOns`
- `get(availableAddOnSid:)`: `GET /marketplace/AvailableAddOns/{availableAddOnSid}`

### `TwilioPreviewContracts.API.Marketplace.AvailableAddOns.Extensions`

- `get(availableAddOnSid:sid:)`: `GET /marketplace/AvailableAddOns/{availableAddOnSid}/Extensions/{sid}`
- `list(availableAddOnSid:_:)`: `GET /marketplace/AvailableAddOns/{availableAddOnSid}/Extensions`

### `TwilioPreviewContracts.API.Marketplace.InstalledAddOns`

- `list(_:)`: `GET /marketplace/InstalledAddOns`
- `create(_:)`: `POST /marketplace/InstalledAddOns`
- `get(installedAddOnSid:)`: `GET /marketplace/InstalledAddOns/{installedAddOnSid}`
- `update(installedAddOnSid:_:)`: `POST /marketplace/InstalledAddOns/{installedAddOnSid}`
- `delete(installedAddOnSid:)`: `DELETE /marketplace/InstalledAddOns/{installedAddOnSid}`

### `TwilioPreviewContracts.API.Marketplace.InstalledAddOns.Extensions`

- `get(installedAddOnSid:sid:)`: `GET /marketplace/InstalledAddOns/{installedAddOnSid}/Extensions/{sid}`
- `update(installedAddOnSid:sid:_:)`: `POST /marketplace/InstalledAddOns/{installedAddOnSid}/Extensions/{sid}`
- `list(installedAddOnSid:_:)`: `GET /marketplace/InstalledAddOns/{installedAddOnSid}/Extensions`

### `TwilioPreviewContracts.API.Wireless.Commands`

- `get(sid:)`: `GET /wireless/Commands/{sid}`
- `list(_:)`: `GET /wireless/Commands`
- `create(_:)`: `POST /wireless/Commands`

### `TwilioPreviewContracts.API.Wireless.RatePlans`

- `list(_:)`: `GET /wireless/RatePlans`
- `create(_:)`: `POST /wireless/RatePlans`
- `get(sid:)`: `GET /wireless/RatePlans/{sid}`
- `update(sid:_:)`: `POST /wireless/RatePlans/{sid}`
- `delete(sid:)`: `DELETE /wireless/RatePlans/{sid}`

### `TwilioPreviewContracts.API.Wireless.Sims`

- `list(_:)`: `GET /wireless/Sims`
- `get(simSid:)`: `GET /wireless/Sims/{simSid}`
- `update(simSid:_:)`: `POST /wireless/Sims/{simSid}`

### `TwilioPreviewContracts.API.Wireless.Sims.Usage`

- `get(simSid:_:)`: `GET /wireless/Sims/{simSid}/Usage`

### `TwilioPricingContracts.API.V1.Messaging.Countries`

- `list(_:)`: `GET /v1/Messaging/Countries`
- `get(isoCountry:)`: `GET /v1/Messaging/Countries/{isoCountry}`

### `TwilioPricingContracts.API.V1.PhoneNumbers.Countries`

- `list(_:)`: `GET /v1/PhoneNumbers/Countries`
- `get(isoCountry:)`: `GET /v1/PhoneNumbers/Countries/{isoCountry}`

### `TwilioPricingContracts.API.V1.Voice.Countries`

- `list(_:)`: `GET /v1/Voice/Countries`
- `get(isoCountry:)`: `GET /v1/Voice/Countries/{isoCountry}`

### `TwilioPricingContracts.API.V1.Voice.Numbers`

- `get(number:)`: `GET /v1/Voice/Numbers/{number}`

### `TwilioPricingContracts.API.V2.Trunking.Countries`

- `list(_:)`: `GET /v2/Trunking/Countries`
- `get(isoCountry:)`: `GET /v2/Trunking/Countries/{isoCountry}`

### `TwilioPricingContracts.API.V2.Trunking.Numbers`

- `get(destinationNumber:_:)`: `GET /v2/Trunking/Numbers/{destinationNumber}`

### `TwilioPricingContracts.API.V2.Voice.Countries`

- `list(_:)`: `GET /v2/Voice/Countries`
- `get(isoCountry:)`: `GET /v2/Voice/Countries/{isoCountry}`

### `TwilioPricingContracts.API.V2.Voice.Numbers`

- `get(destinationNumber:_:)`: `GET /v2/Voice/Numbers/{destinationNumber}`

### `TwilioProxyContracts.API.V1.Services`

- `list(_:)`: `GET /v1/Services`
- `create(_:)`: `POST /v1/Services`
- `get(serviceSid:)`: `GET /v1/Services/{serviceSid}`
- `update(serviceSid:_:)`: `POST /v1/Services/{serviceSid}`
- `delete(serviceSid:)`: `DELETE /v1/Services/{serviceSid}`

### `TwilioProxyContracts.API.V1.Services.PhoneNumbers`

- `list(serviceSid:_:)`: `GET /v1/Services/{serviceSid}/PhoneNumbers`
- `create(serviceSid:_:)`: `POST /v1/Services/{serviceSid}/PhoneNumbers`
- `get(serviceSid:sid:)`: `GET /v1/Services/{serviceSid}/PhoneNumbers/{sid}`
- `update(serviceSid:sid:_:)`: `POST /v1/Services/{serviceSid}/PhoneNumbers/{sid}`
- `delete(serviceSid:sid:)`: `DELETE /v1/Services/{serviceSid}/PhoneNumbers/{sid}`

### `TwilioProxyContracts.API.V1.Services.Sessions`

- `list(serviceSid:_:)`: `GET /v1/Services/{serviceSid}/Sessions`
- `create(serviceSid:_:)`: `POST /v1/Services/{serviceSid}/Sessions`
- `get(serviceSid:sessionSid:)`: `GET /v1/Services/{serviceSid}/Sessions/{sessionSid}`
- `update(serviceSid:sessionSid:_:)`: `POST /v1/Services/{serviceSid}/Sessions/{sessionSid}`
- `delete(serviceSid:sessionSid:)`: `DELETE /v1/Services/{serviceSid}/Sessions/{sessionSid}`

### `TwilioProxyContracts.API.V1.Services.Sessions.Interactions`

- `get(serviceSid:sessionSid:sid:)`: `GET /v1/Services/{serviceSid}/Sessions/{sessionSid}/Interactions/{sid}`
- `delete(serviceSid:sessionSid:sid:)`: `DELETE /v1/Services/{serviceSid}/Sessions/{sessionSid}/Interactions/{sid}`
- `list(serviceSid:sessionSid:_:)`: `GET /v1/Services/{serviceSid}/Sessions/{sessionSid}/Interactions`

### `TwilioProxyContracts.API.V1.Services.Sessions.Participants`

- `list(serviceSid:sessionSid:_:)`: `GET /v1/Services/{serviceSid}/Sessions/{sessionSid}/Participants`
- `create(serviceSid:sessionSid:_:)`: `POST /v1/Services/{serviceSid}/Sessions/{sessionSid}/Participants`
- `get(serviceSid:sessionSid:participantSid:)`: `GET /v1/Services/{serviceSid}/Sessions/{sessionSid}/Participants/{participantSid}`
- `delete(serviceSid:sessionSid:participantSid:)`: `DELETE /v1/Services/{serviceSid}/Sessions/{sessionSid}/Participants/{participantSid}`

### `TwilioProxyContracts.API.V1.Services.Sessions.Participants.MessageInteractions`

- `list(serviceSid:sessionSid:participantSid:_:)`: `GET /v1/Services/{serviceSid}/Sessions/{sessionSid}/Participants/{participantSid}/MessageInteractions`
- `create(serviceSid:sessionSid:participantSid:_:)`: `POST /v1/Services/{serviceSid}/Sessions/{sessionSid}/Participants/{participantSid}/MessageInteractions`
- `get(serviceSid:sessionSid:participantSid:sid:)`: `GET /v1/Services/{serviceSid}/Sessions/{sessionSid}/Participants/{participantSid}/MessageInteractions/{sid}`

### `TwilioRoutesContracts.API.V2.PhoneNumbers`

- `get(phoneNumber:)`: `GET /v2/PhoneNumbers/{phoneNumber}`
- `update(phoneNumber:_:)`: `POST /v2/PhoneNumbers/{phoneNumber}`

### `TwilioRoutesContracts.API.V2.SipDomains`

- `get(sipDomain:)`: `GET /v2/SipDomains/{sipDomain}`
- `update(sipDomain:_:)`: `POST /v2/SipDomains/{sipDomain}`

### `TwilioRoutesContracts.API.V2.Trunks`

- `get(sipTrunkDomain:)`: `GET /v2/Trunks/{sipTrunkDomain}`
- `update(sipTrunkDomain:_:)`: `POST /v2/Trunks/{sipTrunkDomain}`

### `TwilioRoutesContracts.API.V3.PhoneNumbers`

- `get(phoneNumber:)`: `GET /v3/PhoneNumbers/{phoneNumber}`
- `update(phoneNumber:_:)`: `POST /v3/PhoneNumbers/{phoneNumber}`

### `TwilioRoutesContracts.API.V3.ShortCodes`

- `get(isoCountryCode:shortCode:)`: `GET /v3/ShortCodes/{isoCountryCode}/{shortCode}`
- `update(isoCountryCode:shortCode:_:)`: `POST /v3/ShortCodes/{isoCountryCode}/{shortCode}`

### `TwilioServerlessContracts.API.V1.Services`

- `list(_:)`: `GET /v1/Services`
- `create(_:)`: `POST /v1/Services`
- `get(serviceSid:)`: `GET /v1/Services/{serviceSid}`
- `update(serviceSid:_:)`: `POST /v1/Services/{serviceSid}`
- `delete(serviceSid:)`: `DELETE /v1/Services/{serviceSid}`

### `TwilioServerlessContracts.API.V1.Services.Assets`

- `list(serviceSid:_:)`: `GET /v1/Services/{serviceSid}/Assets`
- `create(serviceSid:_:)`: `POST /v1/Services/{serviceSid}/Assets`
- `get(serviceSid:assetSid:)`: `GET /v1/Services/{serviceSid}/Assets/{assetSid}`
- `update(serviceSid:assetSid:_:)`: `POST /v1/Services/{serviceSid}/Assets/{assetSid}`
- `delete(serviceSid:assetSid:)`: `DELETE /v1/Services/{serviceSid}/Assets/{assetSid}`

### `TwilioServerlessContracts.API.V1.Services.Assets.Versions`

- `list(serviceSid:assetSid:_:)`: `GET /v1/Services/{serviceSid}/Assets/{assetSid}/Versions`
- `get(serviceSid:assetSid:sid:)`: `GET /v1/Services/{serviceSid}/Assets/{assetSid}/Versions/{sid}`

### `TwilioServerlessContracts.API.V1.Services.Builds`

- `list(serviceSid:_:)`: `GET /v1/Services/{serviceSid}/Builds`
- `create(serviceSid:_:)`: `POST /v1/Services/{serviceSid}/Builds`
- `get(serviceSid:sid:)`: `GET /v1/Services/{serviceSid}/Builds/{sid}`
- `delete(serviceSid:sid:)`: `DELETE /v1/Services/{serviceSid}/Builds/{sid}`

### `TwilioServerlessContracts.API.V1.Services.Builds.Status`

- `get(serviceSid:sid:)`: `GET /v1/Services/{serviceSid}/Builds/{sid}/Status`

### `TwilioServerlessContracts.API.V1.Services.Builds.StatusDetails`

- `get(serviceSid:sid:)`: `GET /v1/Services/{serviceSid}/Builds/{sid}/StatusDetails`

### `TwilioServerlessContracts.API.V1.Services.Environments`

- `list(serviceSid:_:)`: `GET /v1/Services/{serviceSid}/Environments`
- `create(serviceSid:_:)`: `POST /v1/Services/{serviceSid}/Environments`
- `get(serviceSid:environmentSid:)`: `GET /v1/Services/{serviceSid}/Environments/{environmentSid}`
- `delete(serviceSid:environmentSid:)`: `DELETE /v1/Services/{serviceSid}/Environments/{environmentSid}`

### `TwilioServerlessContracts.API.V1.Services.Environments.Deployments`

- `list(serviceSid:environmentSid:_:)`: `GET /v1/Services/{serviceSid}/Environments/{environmentSid}/Deployments`
- `create(serviceSid:environmentSid:_:)`: `POST /v1/Services/{serviceSid}/Environments/{environmentSid}/Deployments`
- `get(serviceSid:environmentSid:sid:)`: `GET /v1/Services/{serviceSid}/Environments/{environmentSid}/Deployments/{sid}`

### `TwilioServerlessContracts.API.V1.Services.Environments.Logs`

- `list(serviceSid:environmentSid:_:)`: `GET /v1/Services/{serviceSid}/Environments/{environmentSid}/Logs`
- `get(serviceSid:environmentSid:sid:)`: `GET /v1/Services/{serviceSid}/Environments/{environmentSid}/Logs/{sid}`

### `TwilioServerlessContracts.API.V1.Services.Environments.Variables`

- `list(serviceSid:environmentSid:_:)`: `GET /v1/Services/{serviceSid}/Environments/{environmentSid}/Variables`
- `create(serviceSid:environmentSid:_:)`: `POST /v1/Services/{serviceSid}/Environments/{environmentSid}/Variables`
- `get(serviceSid:environmentSid:sid:)`: `GET /v1/Services/{serviceSid}/Environments/{environmentSid}/Variables/{sid}`
- `update(serviceSid:environmentSid:sid:_:)`: `POST /v1/Services/{serviceSid}/Environments/{environmentSid}/Variables/{sid}`
- `delete(serviceSid:environmentSid:sid:)`: `DELETE /v1/Services/{serviceSid}/Environments/{environmentSid}/Variables/{sid}`

### `TwilioServerlessContracts.API.V1.Services.Functions`

- `list(serviceSid:_:)`: `GET /v1/Services/{serviceSid}/Functions`
- `create(serviceSid:_:)`: `POST /v1/Services/{serviceSid}/Functions`
- `get(serviceSid:functionSid:)`: `GET /v1/Services/{serviceSid}/Functions/{functionSid}`
- `update(serviceSid:functionSid:_:)`: `POST /v1/Services/{serviceSid}/Functions/{functionSid}`
- `delete(serviceSid:functionSid:)`: `DELETE /v1/Services/{serviceSid}/Functions/{functionSid}`

### `TwilioServerlessContracts.API.V1.Services.Functions.Versions`

- `list(serviceSid:functionSid:_:)`: `GET /v1/Services/{serviceSid}/Functions/{functionSid}/Versions`
- `get(serviceSid:functionSid:sid:)`: `GET /v1/Services/{serviceSid}/Functions/{functionSid}/Versions/{sid}`

### `TwilioServerlessContracts.API.V1.Services.Functions.Versions.Content`

- `get(serviceSid:functionSid:sid:)`: `GET /v1/Services/{serviceSid}/Functions/{functionSid}/Versions/{sid}/Content`

### `TwilioStudioContracts.API.V1.Flows`

- `list(_:)`: `GET /v1/Flows`
- `get(flowSid:)`: `GET /v1/Flows/{flowSid}`
- `delete(flowSid:)`: `DELETE /v1/Flows/{flowSid}`

### `TwilioStudioContracts.API.V1.Flows.Engagements`

- `list(flowSid:_:)`: `GET /v1/Flows/{flowSid}/Engagements`
- `create(flowSid:_:)`: `POST /v1/Flows/{flowSid}/Engagements`
- `get(flowSid:engagementSid:)`: `GET /v1/Flows/{flowSid}/Engagements/{engagementSid}`
- `delete(flowSid:engagementSid:)`: `DELETE /v1/Flows/{flowSid}/Engagements/{engagementSid}`

### `TwilioStudioContracts.API.V1.Flows.Engagements.Context`

- `get(flowSid:engagementSid:)`: `GET /v1/Flows/{flowSid}/Engagements/{engagementSid}/Context`

### `TwilioStudioContracts.API.V1.Flows.Engagements.Steps`

- `list(flowSid:engagementSid:_:)`: `GET /v1/Flows/{flowSid}/Engagements/{engagementSid}/Steps`
- `get(flowSid:engagementSid:stepSid:)`: `GET /v1/Flows/{flowSid}/Engagements/{engagementSid}/Steps/{stepSid}`

### `TwilioStudioContracts.API.V1.Flows.Engagements.Steps.Context`

- `get(flowSid:engagementSid:stepSid:)`: `GET /v1/Flows/{flowSid}/Engagements/{engagementSid}/Steps/{stepSid}/Context`

### `TwilioStudioContracts.API.V1.Flows.Executions`

- `list(flowSid:_:)`: `GET /v1/Flows/{flowSid}/Executions`
- `create(flowSid:_:)`: `POST /v1/Flows/{flowSid}/Executions`
- `get(flowSid:executionSid:)`: `GET /v1/Flows/{flowSid}/Executions/{executionSid}`
- `update(flowSid:executionSid:_:)`: `POST /v1/Flows/{flowSid}/Executions/{executionSid}`
- `delete(flowSid:executionSid:)`: `DELETE /v1/Flows/{flowSid}/Executions/{executionSid}`

### `TwilioStudioContracts.API.V1.Flows.Executions.Context`

- `get(flowSid:executionSid:)`: `GET /v1/Flows/{flowSid}/Executions/{executionSid}/Context`

### `TwilioStudioContracts.API.V1.Flows.Executions.Steps`

- `list(flowSid:executionSid:_:)`: `GET /v1/Flows/{flowSid}/Executions/{executionSid}/Steps`
- `get(flowSid:executionSid:stepSid:)`: `GET /v1/Flows/{flowSid}/Executions/{executionSid}/Steps/{stepSid}`

### `TwilioStudioContracts.API.V1.Flows.Executions.Steps.Context`

- `get(flowSid:executionSid:stepSid:)`: `GET /v1/Flows/{flowSid}/Executions/{executionSid}/Steps/{stepSid}/Context`

### `TwilioStudioContracts.API.V2.Flows`

- `list(_:)`: `GET /v2/Flows`
- `create(_:)`: `POST /v2/Flows`
- `get(flowSid:)`: `GET /v2/Flows/{flowSid}`
- `update(flowSid:_:)`: `POST /v2/Flows/{flowSid}`
- `delete(flowSid:)`: `DELETE /v2/Flows/{flowSid}`

### `TwilioStudioContracts.API.V2.Flows.Executions`

- `list(flowSid:_:)`: `GET /v2/Flows/{flowSid}/Executions`
- `create(flowSid:_:)`: `POST /v2/Flows/{flowSid}/Executions`
- `get(flowSid:executionSid:)`: `GET /v2/Flows/{flowSid}/Executions/{executionSid}`
- `update(flowSid:executionSid:_:)`: `POST /v2/Flows/{flowSid}/Executions/{executionSid}`
- `delete(flowSid:executionSid:)`: `DELETE /v2/Flows/{flowSid}/Executions/{executionSid}`

### `TwilioStudioContracts.API.V2.Flows.Executions.Context`

- `get(flowSid:executionSid:)`: `GET /v2/Flows/{flowSid}/Executions/{executionSid}/Context`

### `TwilioStudioContracts.API.V2.Flows.Executions.Steps`

- `list(flowSid:executionSid:_:)`: `GET /v2/Flows/{flowSid}/Executions/{executionSid}/Steps`
- `get(flowSid:executionSid:stepSid:)`: `GET /v2/Flows/{flowSid}/Executions/{executionSid}/Steps/{stepSid}`

### `TwilioStudioContracts.API.V2.Flows.Executions.Steps.Context`

- `get(flowSid:executionSid:stepSid:)`: `GET /v2/Flows/{flowSid}/Executions/{executionSid}/Steps/{stepSid}/Context`

### `TwilioStudioContracts.API.V2.Flows.Revisions`

- `list(flowSid:_:)`: `GET /v2/Flows/{flowSid}/Revisions`
- `get(flowSid:revision:)`: `GET /v2/Flows/{flowSid}/Revisions/{revision}`

### `TwilioStudioContracts.API.V2.Flows.TestUsers`

- `get(flowSid:)`: `GET /v2/Flows/{flowSid}/TestUsers`
- `update(flowSid:_:)`: `POST /v2/Flows/{flowSid}/TestUsers`

### `TwilioStudioContracts.API.V2.Flows.Validate`

- `create(_:)`: `POST /v2/Flows/Validate`

### `TwilioSupersimContracts.API.V1.ESimProfiles`

- `list(_:)`: `GET /v1/ESimProfiles`
- `create(_:)`: `POST /v1/ESimProfiles`
- `get(sid:)`: `GET /v1/ESimProfiles/{sid}`

### `TwilioSupersimContracts.API.V1.Fleets`

- `list(_:)`: `GET /v1/Fleets`
- `create(_:)`: `POST /v1/Fleets`
- `get(sid:)`: `GET /v1/Fleets/{sid}`
- `update(sid:_:)`: `POST /v1/Fleets/{sid}`

### `TwilioSupersimContracts.API.V1.IpCommands`

- `list(_:)`: `GET /v1/IpCommands`
- `create(_:)`: `POST /v1/IpCommands`
- `get(sid:)`: `GET /v1/IpCommands/{sid}`

### `TwilioSupersimContracts.API.V1.NetworkAccessProfiles`

- `list(_:)`: `GET /v1/NetworkAccessProfiles`
- `create(_:)`: `POST /v1/NetworkAccessProfiles`
- `get(networkAccessProfileSid:)`: `GET /v1/NetworkAccessProfiles/{networkAccessProfileSid}`
- `update(networkAccessProfileSid:_:)`: `POST /v1/NetworkAccessProfiles/{networkAccessProfileSid}`

### `TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Networks`

- `list(networkAccessProfileSid:_:)`: `GET /v1/NetworkAccessProfiles/{networkAccessProfileSid}/Networks`
- `create(networkAccessProfileSid:_:)`: `POST /v1/NetworkAccessProfiles/{networkAccessProfileSid}/Networks`
- `get(networkAccessProfileSid:sid:)`: `GET /v1/NetworkAccessProfiles/{networkAccessProfileSid}/Networks/{sid}`
- `delete(networkAccessProfileSid:sid:)`: `DELETE /v1/NetworkAccessProfiles/{networkAccessProfileSid}/Networks/{sid}`

### `TwilioSupersimContracts.API.V1.Networks`

- `get(sid:)`: `GET /v1/Networks/{sid}`
- `list(_:)`: `GET /v1/Networks`

### `TwilioSupersimContracts.API.V1.SettingsUpdates`

- `list(_:)`: `GET /v1/SettingsUpdates`

### `TwilioSupersimContracts.API.V1.Sims`

- `list(_:)`: `GET /v1/Sims`
- `create(_:)`: `POST /v1/Sims`
- `get(simSid:)`: `GET /v1/Sims/{simSid}`
- `update(simSid:_:)`: `POST /v1/Sims/{simSid}`

### `TwilioSupersimContracts.API.V1.Sims.BillingPeriods`

- `list(simSid:_:)`: `GET /v1/Sims/{simSid}/BillingPeriods`

### `TwilioSupersimContracts.API.V1.Sims.IpAddresses`

- `list(simSid:_:)`: `GET /v1/Sims/{simSid}/IpAddresses`

### `TwilioSupersimContracts.API.V1.SmsCommands`

- `list(_:)`: `GET /v1/SmsCommands`
- `create(_:)`: `POST /v1/SmsCommands`
- `get(sid:)`: `GET /v1/SmsCommands/{sid}`

### `TwilioSupersimContracts.API.V1.UsageRecords`

- `list(_:)`: `GET /v1/UsageRecords`

### `TwilioSyncContracts.API.V1.Services`

- `list(_:)`: `GET /v1/Services`
- `create(_:)`: `POST /v1/Services`
- `get(serviceSid:)`: `GET /v1/Services/{serviceSid}`
- `update(serviceSid:_:)`: `POST /v1/Services/{serviceSid}`
- `delete(serviceSid:)`: `DELETE /v1/Services/{serviceSid}`

### `TwilioSyncContracts.API.V1.Services.Documents`

- `list(serviceSid:_:)`: `GET /v1/Services/{serviceSid}/Documents`
- `create(serviceSid:_:)`: `POST /v1/Services/{serviceSid}/Documents`
- `get(serviceSid:documentSid:)`: `GET /v1/Services/{serviceSid}/Documents/{documentSid}`
- `update(serviceSid:documentSid:_:_:)`: `POST /v1/Services/{serviceSid}/Documents/{documentSid}`
- `delete(serviceSid:documentSid:)`: `DELETE /v1/Services/{serviceSid}/Documents/{documentSid}`

### `TwilioSyncContracts.API.V1.Services.Documents.Permissions`

- `get(serviceSid:documentSid:identity:)`: `GET /v1/Services/{serviceSid}/Documents/{documentSid}/Permissions/{identity}`
- `update(serviceSid:documentSid:identity:_:)`: `POST /v1/Services/{serviceSid}/Documents/{documentSid}/Permissions/{identity}`
- `delete(serviceSid:documentSid:identity:)`: `DELETE /v1/Services/{serviceSid}/Documents/{documentSid}/Permissions/{identity}`
- `list(serviceSid:documentSid:_:)`: `GET /v1/Services/{serviceSid}/Documents/{documentSid}/Permissions`

### `TwilioSyncContracts.API.V1.Services.Lists`

- `list(serviceSid:_:)`: `GET /v1/Services/{serviceSid}/Lists`
- `create(serviceSid:_:)`: `POST /v1/Services/{serviceSid}/Lists`
- `get(serviceSid:listSid:)`: `GET /v1/Services/{serviceSid}/Lists/{listSid}`
- `update(serviceSid:listSid:_:)`: `POST /v1/Services/{serviceSid}/Lists/{listSid}`
- `delete(serviceSid:listSid:)`: `DELETE /v1/Services/{serviceSid}/Lists/{listSid}`

### `TwilioSyncContracts.API.V1.Services.Lists.Items`

- `get(serviceSid:listSid:index:)`: `GET /v1/Services/{serviceSid}/Lists/{listSid}/Items/{index}`
- `update(serviceSid:listSid:index:_:_:)`: `POST /v1/Services/{serviceSid}/Lists/{listSid}/Items/{index}`
- `delete(serviceSid:listSid:index:_:)`: `DELETE /v1/Services/{serviceSid}/Lists/{listSid}/Items/{index}`
- `list(serviceSid:listSid:_:)`: `GET /v1/Services/{serviceSid}/Lists/{listSid}/Items`
- `create(serviceSid:listSid:_:)`: `POST /v1/Services/{serviceSid}/Lists/{listSid}/Items`

### `TwilioSyncContracts.API.V1.Services.Lists.Permissions`

- `get(serviceSid:listSid:identity:)`: `GET /v1/Services/{serviceSid}/Lists/{listSid}/Permissions/{identity}`
- `update(serviceSid:listSid:identity:_:)`: `POST /v1/Services/{serviceSid}/Lists/{listSid}/Permissions/{identity}`
- `delete(serviceSid:listSid:identity:)`: `DELETE /v1/Services/{serviceSid}/Lists/{listSid}/Permissions/{identity}`
- `list(serviceSid:listSid:_:)`: `GET /v1/Services/{serviceSid}/Lists/{listSid}/Permissions`

### `TwilioSyncContracts.API.V1.Services.Maps`

- `list(serviceSid:_:)`: `GET /v1/Services/{serviceSid}/Maps`
- `create(serviceSid:_:)`: `POST /v1/Services/{serviceSid}/Maps`
- `get(serviceSid:mapSid:)`: `GET /v1/Services/{serviceSid}/Maps/{mapSid}`
- `update(serviceSid:mapSid:_:)`: `POST /v1/Services/{serviceSid}/Maps/{mapSid}`
- `delete(serviceSid:mapSid:)`: `DELETE /v1/Services/{serviceSid}/Maps/{mapSid}`

### `TwilioSyncContracts.API.V1.Services.Maps.Items`

- `get(serviceSid:mapSid:key:)`: `GET /v1/Services/{serviceSid}/Maps/{mapSid}/Items/{key}`
- `update(serviceSid:mapSid:key:_:_:)`: `POST /v1/Services/{serviceSid}/Maps/{mapSid}/Items/{key}`
- `delete(serviceSid:mapSid:key:_:)`: `DELETE /v1/Services/{serviceSid}/Maps/{mapSid}/Items/{key}`
- `list(serviceSid:mapSid:_:)`: `GET /v1/Services/{serviceSid}/Maps/{mapSid}/Items`
- `create(serviceSid:mapSid:_:)`: `POST /v1/Services/{serviceSid}/Maps/{mapSid}/Items`

### `TwilioSyncContracts.API.V1.Services.Maps.Permissions`

- `get(serviceSid:mapSid:identity:)`: `GET /v1/Services/{serviceSid}/Maps/{mapSid}/Permissions/{identity}`
- `update(serviceSid:mapSid:identity:_:)`: `POST /v1/Services/{serviceSid}/Maps/{mapSid}/Permissions/{identity}`
- `delete(serviceSid:mapSid:identity:)`: `DELETE /v1/Services/{serviceSid}/Maps/{mapSid}/Permissions/{identity}`
- `list(serviceSid:mapSid:_:)`: `GET /v1/Services/{serviceSid}/Maps/{mapSid}/Permissions`

### `TwilioSyncContracts.API.V1.Services.Streams`

- `createMessage(serviceSid:streamSid:_:)`: `POST /v1/Services/{serviceSid}/Streams/{streamSid}/Messages`
- `list(serviceSid:_:)`: `GET /v1/Services/{serviceSid}/Streams`
- `create(serviceSid:_:)`: `POST /v1/Services/{serviceSid}/Streams`
- `get(serviceSid:streamSid:)`: `GET /v1/Services/{serviceSid}/Streams/{streamSid}`
- `update(serviceSid:streamSid:_:)`: `POST /v1/Services/{serviceSid}/Streams/{streamSid}`
- `delete(serviceSid:streamSid:)`: `DELETE /v1/Services/{serviceSid}/Streams/{streamSid}`

### `TwilioTaskrouterContracts.API.V1.Workspaces`

- `list(_:)`: `GET /v1/Workspaces`
- `create(_:)`: `POST /v1/Workspaces`
- `get(workspaceSid:)`: `GET /v1/Workspaces/{workspaceSid}`
- `update(workspaceSid:_:)`: `POST /v1/Workspaces/{workspaceSid}`
- `delete(workspaceSid:)`: `DELETE /v1/Workspaces/{workspaceSid}`

### `TwilioTaskrouterContracts.API.V1.Workspaces.Activities`

- `get(workspaceSid:sid:)`: `GET /v1/Workspaces/{workspaceSid}/Activities/{sid}`
- `update(workspaceSid:sid:_:)`: `POST /v1/Workspaces/{workspaceSid}/Activities/{sid}`
- `delete(workspaceSid:sid:)`: `DELETE /v1/Workspaces/{workspaceSid}/Activities/{sid}`
- `list(workspaceSid:_:)`: `GET /v1/Workspaces/{workspaceSid}/Activities`
- `create(workspaceSid:_:)`: `POST /v1/Workspaces/{workspaceSid}/Activities`

### `TwilioTaskrouterContracts.API.V1.Workspaces.CumulativeStatistics`

- `get(workspaceSid:_:)`: `GET /v1/Workspaces/{workspaceSid}/CumulativeStatistics`

### `TwilioTaskrouterContracts.API.V1.Workspaces.Events`

- `get(workspaceSid:sid:)`: `GET /v1/Workspaces/{workspaceSid}/Events/{sid}`
- `list(workspaceSid:_:)`: `GET /v1/Workspaces/{workspaceSid}/Events`

### `TwilioTaskrouterContracts.API.V1.Workspaces.RealTimeStatistics`

- `get(workspaceSid:_:)`: `GET /v1/Workspaces/{workspaceSid}/RealTimeStatistics`

### `TwilioTaskrouterContracts.API.V1.Workspaces.Statistics`

- `get(workspaceSid:_:)`: `GET /v1/Workspaces/{workspaceSid}/Statistics`

### `TwilioTaskrouterContracts.API.V1.Workspaces.TaskChannels`

- `get(workspaceSid:sid:)`: `GET /v1/Workspaces/{workspaceSid}/TaskChannels/{sid}`
- `update(workspaceSid:sid:_:)`: `POST /v1/Workspaces/{workspaceSid}/TaskChannels/{sid}`
- `delete(workspaceSid:sid:)`: `DELETE /v1/Workspaces/{workspaceSid}/TaskChannels/{sid}`
- `list(workspaceSid:_:)`: `GET /v1/Workspaces/{workspaceSid}/TaskChannels`
- `create(workspaceSid:_:)`: `POST /v1/Workspaces/{workspaceSid}/TaskChannels`

### `TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues`

- `list(workspaceSid:_:)`: `GET /v1/Workspaces/{workspaceSid}/TaskQueues`
- `create(workspaceSid:_:)`: `POST /v1/Workspaces/{workspaceSid}/TaskQueues`
- `get(workspaceSid:taskQueueSid:)`: `GET /v1/Workspaces/{workspaceSid}/TaskQueues/{taskQueueSid}`
- `update(workspaceSid:taskQueueSid:_:)`: `POST /v1/Workspaces/{workspaceSid}/TaskQueues/{taskQueueSid}`
- `delete(workspaceSid:taskQueueSid:)`: `DELETE /v1/Workspaces/{workspaceSid}/TaskQueues/{taskQueueSid}`

### `TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.CumulativeStatistics`

- `get(workspaceSid:taskQueueSid:_:)`: `GET /v1/Workspaces/{workspaceSid}/TaskQueues/{taskQueueSid}/CumulativeStatistics`

### `TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.RealTimeStatistics`

- `create(workspaceSid:_:)`: `POST /v1/Workspaces/{workspaceSid}/TaskQueues/RealTimeStatistics`
- `get(workspaceSid:taskQueueSid:_:)`: `GET /v1/Workspaces/{workspaceSid}/TaskQueues/{taskQueueSid}/RealTimeStatistics`

### `TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Statistics`

- `get(workspaceSid:taskQueueSid:_:)`: `GET /v1/Workspaces/{workspaceSid}/TaskQueues/{taskQueueSid}/Statistics`
- `list(workspaceSid:_:)`: `GET /v1/Workspaces/{workspaceSid}/TaskQueues/Statistics`

### `TwilioTaskrouterContracts.API.V1.Workspaces.Tasks`

- `list(workspaceSid:_:)`: `GET /v1/Workspaces/{workspaceSid}/Tasks`
- `create(workspaceSid:_:)`: `POST /v1/Workspaces/{workspaceSid}/Tasks`
- `get(workspaceSid:taskSid:)`: `GET /v1/Workspaces/{workspaceSid}/Tasks/{taskSid}`
- `update(workspaceSid:taskSid:_:_:)`: `POST /v1/Workspaces/{workspaceSid}/Tasks/{taskSid}`
- `delete(workspaceSid:taskSid:_:)`: `DELETE /v1/Workspaces/{workspaceSid}/Tasks/{taskSid}`

### `TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations`

- `list(workspaceSid:taskSid:_:)`: `GET /v1/Workspaces/{workspaceSid}/Tasks/{taskSid}/Reservations`
- `get(workspaceSid:taskSid:sid:)`: `GET /v1/Workspaces/{workspaceSid}/Tasks/{taskSid}/Reservations/{sid}`
- `update(workspaceSid:taskSid:sid:_:_:)`: `POST /v1/Workspaces/{workspaceSid}/Tasks/{taskSid}/Reservations/{sid}`

### `TwilioTaskrouterContracts.API.V1.Workspaces.Workers`

- `list(workspaceSid:_:)`: `GET /v1/Workspaces/{workspaceSid}/Workers`
- `create(workspaceSid:_:)`: `POST /v1/Workspaces/{workspaceSid}/Workers`
- `get(workspaceSid:workerSid:)`: `GET /v1/Workspaces/{workspaceSid}/Workers/{workerSid}`
- `update(workspaceSid:workerSid:_:_:)`: `POST /v1/Workspaces/{workspaceSid}/Workers/{workerSid}`
- `delete(workspaceSid:workerSid:_:)`: `DELETE /v1/Workspaces/{workspaceSid}/Workers/{workerSid}`

### `TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Channels`

- `list(workspaceSid:workerSid:_:)`: `GET /v1/Workspaces/{workspaceSid}/Workers/{workerSid}/Channels`
- `get(workspaceSid:workerSid:sid:)`: `GET /v1/Workspaces/{workspaceSid}/Workers/{workerSid}/Channels/{sid}`
- `update(workspaceSid:workerSid:sid:_:)`: `POST /v1/Workspaces/{workspaceSid}/Workers/{workerSid}/Channels/{sid}`

### `TwilioTaskrouterContracts.API.V1.Workspaces.Workers.CumulativeStatistics`

- `get(workspaceSid:_:)`: `GET /v1/Workspaces/{workspaceSid}/Workers/CumulativeStatistics`

### `TwilioTaskrouterContracts.API.V1.Workspaces.Workers.RealTimeStatistics`

- `get(workspaceSid:_:)`: `GET /v1/Workspaces/{workspaceSid}/Workers/RealTimeStatistics`

### `TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reservations`

- `list(workspaceSid:workerSid:_:)`: `GET /v1/Workspaces/{workspaceSid}/Workers/{workerSid}/Reservations`
- `get(workspaceSid:workerSid:sid:)`: `GET /v1/Workspaces/{workspaceSid}/Workers/{workerSid}/Reservations/{sid}`
- `update(workspaceSid:workerSid:sid:_:_:)`: `POST /v1/Workspaces/{workspaceSid}/Workers/{workerSid}/Reservations/{sid}`

### `TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Statistics`

- `get(workspaceSid:workerSid:_:)`: `GET /v1/Workspaces/{workspaceSid}/Workers/{workerSid}/Statistics`
- `get(workspaceSid:_:)`: `GET /v1/Workspaces/{workspaceSid}/Workers/Statistics`

### `TwilioTaskrouterContracts.API.V1.Workspaces.Workflows`

- `list(workspaceSid:_:)`: `GET /v1/Workspaces/{workspaceSid}/Workflows`
- `create(workspaceSid:_:)`: `POST /v1/Workspaces/{workspaceSid}/Workflows`
- `get(workspaceSid:workflowSid:)`: `GET /v1/Workspaces/{workspaceSid}/Workflows/{workflowSid}`
- `update(workspaceSid:workflowSid:_:)`: `POST /v1/Workspaces/{workspaceSid}/Workflows/{workflowSid}`
- `delete(workspaceSid:workflowSid:)`: `DELETE /v1/Workspaces/{workspaceSid}/Workflows/{workflowSid}`

### `TwilioTaskrouterContracts.API.V1.Workspaces.Workflows.CumulativeStatistics`

- `get(workspaceSid:workflowSid:_:)`: `GET /v1/Workspaces/{workspaceSid}/Workflows/{workflowSid}/CumulativeStatistics`

### `TwilioTaskrouterContracts.API.V1.Workspaces.Workflows.RealTimeStatistics`

- `get(workspaceSid:workflowSid:_:)`: `GET /v1/Workspaces/{workspaceSid}/Workflows/{workflowSid}/RealTimeStatistics`

### `TwilioTaskrouterContracts.API.V1.Workspaces.Workflows.Statistics`

- `get(workspaceSid:workflowSid:_:)`: `GET /v1/Workspaces/{workspaceSid}/Workflows/{workflowSid}/Statistics`

### `TwilioTrunkingContracts.API.V1.Trunks`

- `list(_:)`: `GET /v1/Trunks`
- `create(_:)`: `POST /v1/Trunks`
- `get(trunkSid:)`: `GET /v1/Trunks/{trunkSid}`
- `update(trunkSid:_:)`: `POST /v1/Trunks/{trunkSid}`
- `delete(trunkSid:)`: `DELETE /v1/Trunks/{trunkSid}`

### `TwilioTrunkingContracts.API.V1.Trunks.CredentialLists`

- `get(trunkSid:sid:)`: `GET /v1/Trunks/{trunkSid}/CredentialLists/{sid}`
- `delete(trunkSid:sid:)`: `DELETE /v1/Trunks/{trunkSid}/CredentialLists/{sid}`
- `list(trunkSid:_:)`: `GET /v1/Trunks/{trunkSid}/CredentialLists`
- `create(trunkSid:_:)`: `POST /v1/Trunks/{trunkSid}/CredentialLists`

### `TwilioTrunkingContracts.API.V1.Trunks.IpAccessControlLists`

- `get(trunkSid:sid:)`: `GET /v1/Trunks/{trunkSid}/IpAccessControlLists/{sid}`
- `delete(trunkSid:sid:)`: `DELETE /v1/Trunks/{trunkSid}/IpAccessControlLists/{sid}`
- `list(trunkSid:_:)`: `GET /v1/Trunks/{trunkSid}/IpAccessControlLists`
- `create(trunkSid:_:)`: `POST /v1/Trunks/{trunkSid}/IpAccessControlLists`

### `TwilioTrunkingContracts.API.V1.Trunks.OriginationUrls`

- `get(trunkSid:sid:)`: `GET /v1/Trunks/{trunkSid}/OriginationUrls/{sid}`
- `update(trunkSid:sid:_:)`: `POST /v1/Trunks/{trunkSid}/OriginationUrls/{sid}`
- `delete(trunkSid:sid:)`: `DELETE /v1/Trunks/{trunkSid}/OriginationUrls/{sid}`
- `list(trunkSid:_:)`: `GET /v1/Trunks/{trunkSid}/OriginationUrls`
- `create(trunkSid:_:)`: `POST /v1/Trunks/{trunkSid}/OriginationUrls`

### `TwilioTrunkingContracts.API.V1.Trunks.PhoneNumbers`

- `get(trunkSid:sid:)`: `GET /v1/Trunks/{trunkSid}/PhoneNumbers/{sid}`
- `delete(trunkSid:sid:)`: `DELETE /v1/Trunks/{trunkSid}/PhoneNumbers/{sid}`
- `list(trunkSid:_:)`: `GET /v1/Trunks/{trunkSid}/PhoneNumbers`
- `create(trunkSid:_:)`: `POST /v1/Trunks/{trunkSid}/PhoneNumbers`

### `TwilioTrunkingContracts.API.V1.Trunks.Recording`

- `get(trunkSid:)`: `GET /v1/Trunks/{trunkSid}/Recording`
- `update(trunkSid:_:)`: `POST /v1/Trunks/{trunkSid}/Recording`

### `TwilioTrusthubContracts.API.V1.A2PBrandRegistrations`

- `create(_:)`: `POST /v1/A2PBrandRegistrations`
- `createEmbeddedSession(id:)`: `POST /v1/A2PBrandRegistrations/{id}/EmbeddedSessions`

### `TwilioTrusthubContracts.API.V1.A2PCampaignRegistrations`

- `create(_:)`: `POST /v1/A2PCampaignRegistrations`
- `createEmbeddedSession(id:)`: `POST /v1/A2PCampaignRegistrations/{id}/EmbeddedSessions`

### `TwilioTrusthubContracts.API.V1.ComplianceInquiries.Customers`

- `initializeCustomerId(customerId:_:)`: `POST /v1/ComplianceInquiries/Customers/{customerId}/Initialize`

### `TwilioTrusthubContracts.API.V1.ComplianceInquiries.Customers.Initialize`

- `create(_:)`: `POST /v1/ComplianceInquiries/Customers/Initialize`

### `TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration.RegulatoryCompliance.GB.Initialize`

- `create(_:)`: `POST /v1/ComplianceInquiries/Registration/RegulatoryCompliance/GB/Initialize`
- `create(registrationId:_:)`: `POST /v1/ComplianceInquiries/Registration/{registrationId}/RegulatoryCompliance/GB/Initialize`

### `TwilioTrusthubContracts.API.V1.ComplianceInquiries.Tollfree.Initialize`

- `create(_:)`: `POST /v1/ComplianceInquiries/Tollfree/Initialize`

### `TwilioTrusthubContracts.API.V1.CustomerProfiles`

- `list(_:)`: `GET /v1/CustomerProfiles`
- `create(_:)`: `POST /v1/CustomerProfiles`
- `get(customerProfileSid:)`: `GET /v1/CustomerProfiles/{customerProfileSid}`
- `update(customerProfileSid:_:)`: `POST /v1/CustomerProfiles/{customerProfileSid}`
- `delete(customerProfileSid:)`: `DELETE /v1/CustomerProfiles/{customerProfileSid}`

### `TwilioTrusthubContracts.API.V1.CustomerProfiles.ChannelEndpointAssignments`

- `list(customerProfileSid:_:)`: `GET /v1/CustomerProfiles/{customerProfileSid}/ChannelEndpointAssignments`
- `create(customerProfileSid:_:)`: `POST /v1/CustomerProfiles/{customerProfileSid}/ChannelEndpointAssignments`
- `get(customerProfileSid:sid:)`: `GET /v1/CustomerProfiles/{customerProfileSid}/ChannelEndpointAssignments/{sid}`
- `delete(customerProfileSid:sid:)`: `DELETE /v1/CustomerProfiles/{customerProfileSid}/ChannelEndpointAssignments/{sid}`

### `TwilioTrusthubContracts.API.V1.CustomerProfiles.EntityAssignments`

- `list(customerProfileSid:_:)`: `GET /v1/CustomerProfiles/{customerProfileSid}/EntityAssignments`
- `create(customerProfileSid:_:)`: `POST /v1/CustomerProfiles/{customerProfileSid}/EntityAssignments`
- `get(customerProfileSid:sid:)`: `GET /v1/CustomerProfiles/{customerProfileSid}/EntityAssignments/{sid}`
- `delete(customerProfileSid:sid:)`: `DELETE /v1/CustomerProfiles/{customerProfileSid}/EntityAssignments/{sid}`

### `TwilioTrusthubContracts.API.V1.CustomerProfiles.Evaluations`

- `list(customerProfileSid:_:)`: `GET /v1/CustomerProfiles/{customerProfileSid}/Evaluations`
- `create(customerProfileSid:_:)`: `POST /v1/CustomerProfiles/{customerProfileSid}/Evaluations`
- `get(customerProfileSid:sid:)`: `GET /v1/CustomerProfiles/{customerProfileSid}/Evaluations/{sid}`

### `TwilioTrusthubContracts.API.V1.CustomerProfiles.ProvisionalCopy`

- `get(customerProfileSid:)`: `GET /v1/CustomerProfiles/{customerProfileSid}/ProvisionalCopy`
- `create(customerProfileSid:)`: `POST /v1/CustomerProfiles/{customerProfileSid}/ProvisionalCopy`

### `TwilioTrusthubContracts.API.V1.EndUserTypes`

- `list(_:)`: `GET /v1/EndUserTypes`
- `get(sid:)`: `GET /v1/EndUserTypes/{sid}`

### `TwilioTrusthubContracts.API.V1.EndUsers`

- `list(_:)`: `GET /v1/EndUsers`
- `create(_:)`: `POST /v1/EndUsers`
- `get(sid:)`: `GET /v1/EndUsers/{sid}`
- `update(sid:_:)`: `POST /v1/EndUsers/{sid}`
- `delete(sid:)`: `DELETE /v1/EndUsers/{sid}`

### `TwilioTrusthubContracts.API.V1.Policies`

- `list(_:)`: `GET /v1/Policies`
- `get(sid:)`: `GET /v1/Policies/{sid}`

### `TwilioTrusthubContracts.API.V1.SupportingDocumentTypes`

- `list(_:)`: `GET /v1/SupportingDocumentTypes`
- `get(sid:)`: `GET /v1/SupportingDocumentTypes/{sid}`

### `TwilioTrusthubContracts.API.V1.SupportingDocuments`

- `list(_:)`: `GET /v1/SupportingDocuments`
- `create(_:)`: `POST /v1/SupportingDocuments`
- `get(sid:)`: `GET /v1/SupportingDocuments/{sid}`
- `update(sid:_:)`: `POST /v1/SupportingDocuments/{sid}`
- `delete(sid:)`: `DELETE /v1/SupportingDocuments/{sid}`

### `TwilioTrusthubContracts.API.V1.TrustProducts`

- `list(_:)`: `GET /v1/TrustProducts`
- `create(_:)`: `POST /v1/TrustProducts`
- `get(trustProductSid:)`: `GET /v1/TrustProducts/{trustProductSid}`
- `update(trustProductSid:_:)`: `POST /v1/TrustProducts/{trustProductSid}`
- `delete(trustProductSid:)`: `DELETE /v1/TrustProducts/{trustProductSid}`

### `TwilioTrusthubContracts.API.V1.TrustProducts.ChannelEndpointAssignments`

- `list(trustProductSid:_:)`: `GET /v1/TrustProducts/{trustProductSid}/ChannelEndpointAssignments`
- `create(trustProductSid:_:)`: `POST /v1/TrustProducts/{trustProductSid}/ChannelEndpointAssignments`
- `get(trustProductSid:sid:)`: `GET /v1/TrustProducts/{trustProductSid}/ChannelEndpointAssignments/{sid}`
- `delete(trustProductSid:sid:)`: `DELETE /v1/TrustProducts/{trustProductSid}/ChannelEndpointAssignments/{sid}`

### `TwilioTrusthubContracts.API.V1.TrustProducts.EntityAssignments`

- `list(trustProductSid:_:)`: `GET /v1/TrustProducts/{trustProductSid}/EntityAssignments`
- `create(trustProductSid:_:)`: `POST /v1/TrustProducts/{trustProductSid}/EntityAssignments`
- `get(trustProductSid:sid:)`: `GET /v1/TrustProducts/{trustProductSid}/EntityAssignments/{sid}`
- `delete(trustProductSid:sid:)`: `DELETE /v1/TrustProducts/{trustProductSid}/EntityAssignments/{sid}`

### `TwilioTrusthubContracts.API.V1.TrustProducts.Evaluations`

- `list(trustProductSid:_:)`: `GET /v1/TrustProducts/{trustProductSid}/Evaluations`
- `create(trustProductSid:_:)`: `POST /v1/TrustProducts/{trustProductSid}/Evaluations`
- `get(trustProductSid:sid:)`: `GET /v1/TrustProducts/{trustProductSid}/Evaluations/{sid}`

### `TwilioTrusthubContracts.API.V1.TrustProducts.ProvisionalCopy`

- `get(trustProductSid:)`: `GET /v1/TrustProducts/{trustProductSid}/ProvisionalCopy`
- `create(trustProductSid:)`: `POST /v1/TrustProducts/{trustProductSid}/ProvisionalCopy`

### `TwilioVerifyContracts.API.V2.Attempts`

- `list(_:)`: `GET /v2/Attempts`
- `get(sid:)`: `GET /v2/Attempts/{sid}`

### `TwilioVerifyContracts.API.V2.Attempts.Summary`

- `get(_:)`: `GET /v2/Attempts/Summary`

### `TwilioVerifyContracts.API.V2.Forms`

- `get(formType:)`: `GET /v2/Forms/{formType}`

### `TwilioVerifyContracts.API.V2.SafeList.Numbers`

- `create(_:)`: `POST /v2/SafeList/Numbers`
- `get(phoneNumber:)`: `GET /v2/SafeList/Numbers/{phoneNumber}`
- `delete(phoneNumber:)`: `DELETE /v2/SafeList/Numbers/{phoneNumber}`

### `TwilioVerifyContracts.API.V2.Services`

- `list(_:)`: `GET /v2/Services`
- `create(_:)`: `POST /v2/Services`
- `verificationCheck(serviceSid:_:)`: `POST /v2/Services/{serviceSid}/VerificationCheck`
- `get(serviceSid:)`: `GET /v2/Services/{serviceSid}`
- `update(serviceSid:_:)`: `POST /v2/Services/{serviceSid}`
- `delete(serviceSid:)`: `DELETE /v2/Services/{serviceSid}`

### `TwilioVerifyContracts.API.V2.Services.AccessTokens`

- `create(serviceSid:_:)`: `POST /v2/Services/{serviceSid}/AccessTokens`
- `get(serviceSid:sid:)`: `GET /v2/Services/{serviceSid}/AccessTokens/{sid}`

### `TwilioVerifyContracts.API.V2.Services.AitProtection`

- `get(serviceSid:channel:)`: `GET /v2/Services/{serviceSid}/AitProtection/{channel}`
- `update(serviceSid:channel:_:)`: `PUT /v2/Services/{serviceSid}/AitProtection/{channel}`

### `TwilioVerifyContracts.API.V2.Services.Entities`

- `list(serviceSid:_:)`: `GET /v2/Services/{serviceSid}/Entities`
- `create(serviceSid:_:)`: `POST /v2/Services/{serviceSid}/Entities`
- `get(serviceSid:identity:)`: `GET /v2/Services/{serviceSid}/Entities/{identity}`
- `delete(serviceSid:identity:)`: `DELETE /v2/Services/{serviceSid}/Entities/{identity}`

### `TwilioVerifyContracts.API.V2.Services.Entities.Challenges`

- `list(serviceSid:identity:_:)`: `GET /v2/Services/{serviceSid}/Entities/{identity}/Challenges`
- `create(serviceSid:identity:_:)`: `POST /v2/Services/{serviceSid}/Entities/{identity}/Challenges`
- `createNotification(serviceSid:identity:challengeSid:_:)`: `POST /v2/Services/{serviceSid}/Entities/{identity}/Challenges/{challengeSid}/Notifications`
- `get(serviceSid:identity:challengeSid:)`: `GET /v2/Services/{serviceSid}/Entities/{identity}/Challenges/{challengeSid}`
- `update(serviceSid:identity:challengeSid:_:)`: `POST /v2/Services/{serviceSid}/Entities/{identity}/Challenges/{challengeSid}`

### `TwilioVerifyContracts.API.V2.Services.Entities.Factors`

- `get(serviceSid:identity:sid:)`: `GET /v2/Services/{serviceSid}/Entities/{identity}/Factors/{sid}`
- `update(serviceSid:identity:sid:_:)`: `POST /v2/Services/{serviceSid}/Entities/{identity}/Factors/{sid}`
- `delete(serviceSid:identity:sid:)`: `DELETE /v2/Services/{serviceSid}/Entities/{identity}/Factors/{sid}`
- `list(serviceSid:identity:_:)`: `GET /v2/Services/{serviceSid}/Entities/{identity}/Factors`
- `create(serviceSid:identity:_:)`: `POST /v2/Services/{serviceSid}/Entities/{identity}/Factors`

### `TwilioVerifyContracts.API.V2.Services.MessagingConfigurations`

- `list(serviceSid:_:)`: `GET /v2/Services/{serviceSid}/MessagingConfigurations`
- `create(serviceSid:_:)`: `POST /v2/Services/{serviceSid}/MessagingConfigurations`
- `get(serviceSid:country:)`: `GET /v2/Services/{serviceSid}/MessagingConfigurations/{country}`
- `update(serviceSid:country:_:)`: `POST /v2/Services/{serviceSid}/MessagingConfigurations/{country}`
- `delete(serviceSid:country:)`: `DELETE /v2/Services/{serviceSid}/MessagingConfigurations/{country}`

### `TwilioVerifyContracts.API.V2.Services.Passkeys.ApproveChallenge`

- `create(serviceSid:_:)`: `POST /v2/Services/{serviceSid}/Passkeys/ApproveChallenge`

### `TwilioVerifyContracts.API.V2.Services.Passkeys.Challenges`

- `create(serviceSid:_:)`: `POST /v2/Services/{serviceSid}/Passkeys/Challenges`

### `TwilioVerifyContracts.API.V2.Services.Passkeys.Factors`

- `create(serviceSid:_:)`: `POST /v2/Services/{serviceSid}/Passkeys/Factors`

### `TwilioVerifyContracts.API.V2.Services.Passkeys.VerifyFactor`

- `create(serviceSid:_:)`: `POST /v2/Services/{serviceSid}/Passkeys/VerifyFactor`

### `TwilioVerifyContracts.API.V2.Services.RateLimits`

- `list(serviceSid:_:)`: `GET /v2/Services/{serviceSid}/RateLimits`
- `create(serviceSid:_:)`: `POST /v2/Services/{serviceSid}/RateLimits`
- `get(serviceSid:rateLimitSid:)`: `GET /v2/Services/{serviceSid}/RateLimits/{rateLimitSid}`
- `update(serviceSid:rateLimitSid:_:)`: `POST /v2/Services/{serviceSid}/RateLimits/{rateLimitSid}`
- `delete(serviceSid:rateLimitSid:)`: `DELETE /v2/Services/{serviceSid}/RateLimits/{rateLimitSid}`

### `TwilioVerifyContracts.API.V2.Services.RateLimits.Buckets`

- `list(serviceSid:rateLimitSid:_:)`: `GET /v2/Services/{serviceSid}/RateLimits/{rateLimitSid}/Buckets`
- `create(serviceSid:rateLimitSid:_:)`: `POST /v2/Services/{serviceSid}/RateLimits/{rateLimitSid}/Buckets`
- `get(serviceSid:rateLimitSid:sid:)`: `GET /v2/Services/{serviceSid}/RateLimits/{rateLimitSid}/Buckets/{sid}`
- `update(serviceSid:rateLimitSid:sid:_:)`: `POST /v2/Services/{serviceSid}/RateLimits/{rateLimitSid}/Buckets/{sid}`
- `delete(serviceSid:rateLimitSid:sid:)`: `DELETE /v2/Services/{serviceSid}/RateLimits/{rateLimitSid}/Buckets/{sid}`

### `TwilioVerifyContracts.API.V2.Services.Verifications`

- `create(serviceSid:_:)`: `POST /v2/Services/{serviceSid}/Verifications`
- `get(serviceSid:sid:)`: `GET /v2/Services/{serviceSid}/Verifications/{sid}`
- `update(serviceSid:sid:_:)`: `POST /v2/Services/{serviceSid}/Verifications/{sid}`

### `TwilioVerifyContracts.API.V2.Services.Webhooks`

- `list(serviceSid:_:)`: `GET /v2/Services/{serviceSid}/Webhooks`
- `create(serviceSid:_:)`: `POST /v2/Services/{serviceSid}/Webhooks`
- `get(serviceSid:sid:)`: `GET /v2/Services/{serviceSid}/Webhooks/{sid}`
- `update(serviceSid:sid:_:)`: `POST /v2/Services/{serviceSid}/Webhooks/{sid}`
- `delete(serviceSid:sid:)`: `DELETE /v2/Services/{serviceSid}/Webhooks/{sid}`

### `TwilioVerifyContracts.API.V2.Templates`

- `list(_:)`: `GET /v2/Templates`

### `TwilioVideoContracts.API.V1.CompositionHooks`

- `get(sid:)`: `GET /v1/CompositionHooks/{sid}`
- `update(sid:_:)`: `POST /v1/CompositionHooks/{sid}`
- `delete(sid:)`: `DELETE /v1/CompositionHooks/{sid}`
- `list(_:)`: `GET /v1/CompositionHooks`
- `create(_:)`: `POST /v1/CompositionHooks`

### `TwilioVideoContracts.API.V1.CompositionSettings.Default`

- `get()`: `GET /v1/CompositionSettings/Default`
- `create(_:)`: `POST /v1/CompositionSettings/Default`

### `TwilioVideoContracts.API.V1.Compositions`

- `get(sid:)`: `GET /v1/Compositions/{sid}`
- `delete(sid:)`: `DELETE /v1/Compositions/{sid}`
- `list(_:)`: `GET /v1/Compositions`
- `create(_:)`: `POST /v1/Compositions`

### `TwilioVideoContracts.API.V1.RecordingSettings.Default`

- `get()`: `GET /v1/RecordingSettings/Default`
- `create(_:)`: `POST /v1/RecordingSettings/Default`

### `TwilioVideoContracts.API.V1.Recordings`

- `get(sid:)`: `GET /v1/Recordings/{sid}`
- `delete(sid:)`: `DELETE /v1/Recordings/{sid}`
- `list(_:)`: `GET /v1/Recordings`

### `TwilioVideoContracts.API.V1.Rooms`

- `list(_:)`: `GET /v1/Rooms`
- `create(_:)`: `POST /v1/Rooms`
- `get(roomSid:)`: `GET /v1/Rooms/{roomSid}`
- `update(roomSid:_:)`: `POST /v1/Rooms/{roomSid}`

### `TwilioVideoContracts.API.V1.Rooms.Participants`

- `list(roomSid:_:)`: `GET /v1/Rooms/{roomSid}/Participants`
- `get(roomSid:participantSid:)`: `GET /v1/Rooms/{roomSid}/Participants/{participantSid}`
- `update(roomSid:participantSid:_:)`: `POST /v1/Rooms/{roomSid}/Participants/{participantSid}`
- `anonymize(roomSid:participantSid:)`: `POST /v1/Rooms/{roomSid}/Participants/{participantSid}/Anonymize`

### `TwilioVideoContracts.API.V1.Rooms.Participants.PublishedTracks`

- `get(roomSid:participantSid:sid:)`: `GET /v1/Rooms/{roomSid}/Participants/{participantSid}/PublishedTracks/{sid}`
- `list(roomSid:participantSid:_:)`: `GET /v1/Rooms/{roomSid}/Participants/{participantSid}/PublishedTracks`

### `TwilioVideoContracts.API.V1.Rooms.Participants.SubscribeRules`

- `get(roomSid:participantSid:)`: `GET /v1/Rooms/{roomSid}/Participants/{participantSid}/SubscribeRules`
- `update(roomSid:participantSid:_:)`: `POST /v1/Rooms/{roomSid}/Participants/{participantSid}/SubscribeRules`

### `TwilioVideoContracts.API.V1.Rooms.Participants.SubscribedTracks`

- `get(roomSid:participantSid:sid:)`: `GET /v1/Rooms/{roomSid}/Participants/{participantSid}/SubscribedTracks/{sid}`
- `list(roomSid:participantSid:_:)`: `GET /v1/Rooms/{roomSid}/Participants/{participantSid}/SubscribedTracks`

### `TwilioVideoContracts.API.V1.Rooms.RecordingRules`

- `get(roomSid:)`: `GET /v1/Rooms/{roomSid}/RecordingRules`
- `update(roomSid:_:)`: `POST /v1/Rooms/{roomSid}/RecordingRules`

### `TwilioVideoContracts.API.V1.Rooms.Recordings`

- `get(roomSid:sid:)`: `GET /v1/Rooms/{roomSid}/Recordings/{sid}`
- `delete(roomSid:sid:)`: `DELETE /v1/Rooms/{roomSid}/Recordings/{sid}`
- `list(roomSid:_:)`: `GET /v1/Rooms/{roomSid}/Recordings`

### `TwilioVideoContracts.API.V1.Rooms.Transcriptions`

- `get(roomSid:ttid:)`: `GET /v1/Rooms/{roomSid}/Transcriptions/{ttid}`
- `update(roomSid:ttid:_:)`: `POST /v1/Rooms/{roomSid}/Transcriptions/{ttid}`
- `list(roomSid:_:)`: `GET /v1/Rooms/{roomSid}/Transcriptions`
- `create(roomSid:_:)`: `POST /v1/Rooms/{roomSid}/Transcriptions`

### `TwilioVoiceContracts.API.V1.Archives.Calls`

- `delete(date:sid:)`: `DELETE /v1/Archives/{date}/Calls/{sid}`

### `TwilioVoiceContracts.API.V1.ByocTrunks`

- `list(_:)`: `GET /v1/ByocTrunks`
- `create(_:)`: `POST /v1/ByocTrunks`
- `get(sid:)`: `GET /v1/ByocTrunks/{sid}`
- `update(sid:_:)`: `POST /v1/ByocTrunks/{sid}`
- `delete(sid:)`: `DELETE /v1/ByocTrunks/{sid}`

### `TwilioVoiceContracts.API.V1.ConnectionPolicies`

- `list(_:)`: `GET /v1/ConnectionPolicies`
- `create(_:)`: `POST /v1/ConnectionPolicies`
- `get(connectionPolicySid:)`: `GET /v1/ConnectionPolicies/{connectionPolicySid}`
- `update(connectionPolicySid:_:)`: `POST /v1/ConnectionPolicies/{connectionPolicySid}`
- `delete(connectionPolicySid:)`: `DELETE /v1/ConnectionPolicies/{connectionPolicySid}`

### `TwilioVoiceContracts.API.V1.ConnectionPolicies.Targets`

- `list(connectionPolicySid:_:)`: `GET /v1/ConnectionPolicies/{connectionPolicySid}/Targets`
- `create(connectionPolicySid:_:)`: `POST /v1/ConnectionPolicies/{connectionPolicySid}/Targets`
- `get(connectionPolicySid:sid:)`: `GET /v1/ConnectionPolicies/{connectionPolicySid}/Targets/{sid}`
- `update(connectionPolicySid:sid:_:)`: `POST /v1/ConnectionPolicies/{connectionPolicySid}/Targets/{sid}`
- `delete(connectionPolicySid:sid:)`: `DELETE /v1/ConnectionPolicies/{connectionPolicySid}/Targets/{sid}`

### `TwilioVoiceContracts.API.V1.DialingPermissions.BulkCountryUpdates`

- `create(_:)`: `POST /v1/DialingPermissions/BulkCountryUpdates`

### `TwilioVoiceContracts.API.V1.DialingPermissions.Countries`

- `get(isoCode:)`: `GET /v1/DialingPermissions/Countries/{isoCode}`
- `list(_:)`: `GET /v1/DialingPermissions/Countries`

### `TwilioVoiceContracts.API.V1.DialingPermissions.Countries.HighRiskSpecialPrefixes`

- `list(isoCode:_:)`: `GET /v1/DialingPermissions/Countries/{isoCode}/HighRiskSpecialPrefixes`

### `TwilioVoiceContracts.API.V1.IpRecords`

- `list(_:)`: `GET /v1/IpRecords`
- `create(_:)`: `POST /v1/IpRecords`
- `get(sid:)`: `GET /v1/IpRecords/{sid}`
- `update(sid:_:)`: `POST /v1/IpRecords/{sid}`
- `delete(sid:)`: `DELETE /v1/IpRecords/{sid}`

### `TwilioVoiceContracts.API.V1.Settings`

- `get()`: `GET /v1/Settings`
- `update(_:)`: `POST /v1/Settings`

### `TwilioVoiceContracts.API.V1.SourceIpMappings`

- `list(_:)`: `GET /v1/SourceIpMappings`
- `create(_:)`: `POST /v1/SourceIpMappings`
- `get(sid:)`: `GET /v1/SourceIpMappings/{sid}`
- `update(sid:_:)`: `POST /v1/SourceIpMappings/{sid}`
- `delete(sid:)`: `DELETE /v1/SourceIpMappings/{sid}`

### `TwilioWebhooksContracts.API.V1.Webhooks.AuthProfiles`

- `list(_:)`: `GET /v1/Webhooks/AuthProfiles`
- `create(_:_:)`: `POST /v1/Webhooks/AuthProfiles`
- `get(authProfileId:)`: `GET /v1/Webhooks/AuthProfiles/{authProfileId}`
- `update(authProfileId:_:)`: `PATCH /v1/Webhooks/AuthProfiles/{authProfileId}`
- `delete(authProfileId:)`: `DELETE /v1/Webhooks/AuthProfiles/{authProfileId}`

### `TwilioWebhooksContracts.API.V1.Webhooks.EdgeZones`

- `list(_:)`: `GET /v1/Webhooks/EdgeZones`

### `TwilioWebhooksContracts.API.V1.Webhooks.Operations`

- `list(_:)`: `GET /v1/Webhooks/Operations`
- `get(operationId:)`: `GET /v1/Webhooks/Operations/{operationId}`

### `TwilioWebhooksContracts.API.V1.Webhooks.Rules`

- `list(_:)`: `GET /v1/Webhooks/Rules`
- `create(_:_:)`: `POST /v1/Webhooks/Rules`
- `get(ruleId:)`: `GET /v1/Webhooks/Rules/{ruleId}`
- `update(ruleId:_:_:)`: `PATCH /v1/Webhooks/Rules/{ruleId}`
- `delete(ruleId:_:)`: `DELETE /v1/Webhooks/Rules/{ruleId}`

### `TwilioWebhooksContracts.API.V1.Webhooks.Settings`

- `list(_:)`: `GET /v1/Webhooks/Settings`
- `create(_:_:)`: `POST /v1/Webhooks/Settings`
- `get(settingId:)`: `GET /v1/Webhooks/Settings/{settingId}`
- `update(settingId:_:)`: `PATCH /v1/Webhooks/Settings/{settingId}`
- `delete(settingId:)`: `DELETE /v1/Webhooks/Settings/{settingId}`

### `TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys`

- `list(_:)`: `GET /v1/Webhooks/SharedKeys`
- `create(_:_:)`: `POST /v1/Webhooks/SharedKeys`
- `get(sharedKeyId:)`: `GET /v1/Webhooks/SharedKeys/{sharedKeyId}`
- `update(sharedKeyId:_:)`: `PATCH /v1/Webhooks/SharedKeys/{sharedKeyId}`
- `delete(sharedKeyId:)`: `DELETE /v1/Webhooks/SharedKeys/{sharedKeyId}`

### `TwilioWebhooksContracts.API.V1.Webhooks.Tests`

- `create(_:)`: `POST /v1/Webhooks/Tests`

### `TwilioWirelessContracts.API.V1.Commands`

- `get(sid:)`: `GET /v1/Commands/{sid}`
- `delete(sid:)`: `DELETE /v1/Commands/{sid}`
- `list(_:)`: `GET /v1/Commands`
- `create(_:)`: `POST /v1/Commands`

### `TwilioWirelessContracts.API.V1.RatePlans`

- `list(_:)`: `GET /v1/RatePlans`
- `create(_:)`: `POST /v1/RatePlans`
- `get(sid:)`: `GET /v1/RatePlans/{sid}`
- `update(sid:_:)`: `POST /v1/RatePlans/{sid}`
- `delete(sid:)`: `DELETE /v1/RatePlans/{sid}`

### `TwilioWirelessContracts.API.V1.Sims`

- `list(_:)`: `GET /v1/Sims`
- `get(simSid:)`: `GET /v1/Sims/{simSid}`
- `update(simSid:_:)`: `POST /v1/Sims/{simSid}`
- `delete(simSid:)`: `DELETE /v1/Sims/{simSid}`

### `TwilioWirelessContracts.API.V1.Sims.DataSessions`

- `list(simSid:_:)`: `GET /v1/Sims/{simSid}/DataSessions`

### `TwilioWirelessContracts.API.V1.Sims.UsageRecords`

- `list(simSid:_:)`: `GET /v1/Sims/{simSid}/UsageRecords`

### `TwilioWirelessContracts.API.V1.UsageRecords`

- `list(_:)`: `GET /v1/UsageRecords`

## Laws

- `Twilio.API.Laws.reads(_:)`
- `Twilio.Accounts.API.Laws.reads(_:)`
- `Twilio.Bulkexports.API.Laws.reads(_:)`
- `Twilio.Chat.API.Laws.reads(_:)`
- `Twilio.Content.API.Laws.reads(_:)`
- `Twilio.Conversations.API.Laws.reads(_:)`
- `Twilio.Events.API.Laws.reads(_:)`
- `Twilio.Flex.API.Laws.reads(_:)`
- `Twilio.Frontline.API.Laws.reads(_:)`
- `Twilio.IAM.API.Laws.reads(_:)`
- `Twilio.IP.Messaging.API.Laws.reads(_:)`
- `Twilio.Insights.API.Laws.reads(_:)`
- `Twilio.Intelligence.API.Laws.reads(_:)`
- `Twilio.Knowledge.API.Laws.reads(_:)`
- `Twilio.Lookups.API.Laws.reads(_:)`
- `Twilio.Marketplace.API.Laws.reads(_:)`
- `Twilio.Memory.API.Laws.reads(_:)`
- `Twilio.Messaging.API.Laws.reads(_:)`
- `Twilio.Monitor.API.Laws.reads(_:)`
- `Twilio.Notify.API.Laws.reads(_:)`
- `Twilio.Numbers.API.Laws.reads(_:)`
- `Twilio.OAuth.API.Laws.reads(_:)`
- `Twilio.Organizations.API.Laws.reads(_:)`
- `Twilio.Preview.API.Laws.reads(_:)`
- `Twilio.Pricing.API.Laws.reads(_:)`
- `Twilio.Proxy.API.Laws.reads(_:)`
- `Twilio.Routes.API.Laws.reads(_:)`
- `Twilio.Serverless.API.Laws.reads(_:)`
- `Twilio.Studio.API.Laws.reads(_:)`
- `Twilio.Supersim.API.Laws.reads(_:)`
- `Twilio.Sync.API.Laws.reads(_:)`
- `Twilio.Taskrouter.API.Laws.reads(_:)`
- `Twilio.Trunking.API.Laws.reads(_:)`
- `Twilio.Trusthub.API.Laws.reads(_:)`
- `Twilio.Verify.API.Laws.reads(_:)`
- `Twilio.Video.API.Laws.reads(_:)`
- `Twilio.Voice.API.Laws.reads(_:)`
- `Twilio.Webhooks.API.Laws.reads(_:)`
- `Twilio.Wireless.API.Laws.reads(_:)`

## Left out

- The calls of `voice.twilio.com` under `/v2` and `/v3`, which stand in `twilio_voice_v2.json` and
  `twilio_voice_v3.json` of Twilio's descriptions.
- SendGrid, which is [twilio-sendgrid](https://github.com/rule-interfaces/twilio-sendgrid).
- The requests Twilio sends to your own address (webhooks), the check of their signature, TwiML and the making of access
  tokens. No description states them.
- The address of a region or an edge, such as `api.dublin.ie1.twilio.com`. `Twilio.origin(of:)` gives the ordinary
  address; `Twilio.client(at:credentials:over:)` takes any other.
- The `Access-Control-*` headers of a reply.

## Notice

The descriptions in `Tests/Fixtures` are Twilio's, under the MIT License and, where a file says so, the Apache License
2.0, which stand beside them, and keep those licences. Our AGPL and commercial licence cover only what we add. This
package is independent of Twilio and not affiliated with it.
