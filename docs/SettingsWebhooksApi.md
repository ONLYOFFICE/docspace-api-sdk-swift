# SettingsWebhooksApi

All URIs are relative to *https://your-docspace.onlyoffice.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**createWebhook**](SettingsWebhooksApi.md#createwebhook) | **POST** /api/2.0/settings/webhook | Create a webhook
[**enableWebhook**](SettingsWebhooksApi.md#enablewebhook) | **PUT** /api/2.0/settings/webhook/enable | Switch a webhook on or off
[**getTenantWebhooks**](SettingsWebhooksApi.md#gettenantwebhooks) | **GET** /api/2.0/settings/webhook | Get the portal webhooks
[**getWebhookTriggers**](SettingsWebhooksApi.md#getwebhooktriggers) | **GET** /api/2.0/settings/webhook/triggers | Get the webhook triggers
[**getWebhooksLogs**](SettingsWebhooksApi.md#getwebhookslogs) | **GET** /api/2.0/settings/webhooks/log | Get the webhook delivery log
[**removeWebhook**](SettingsWebhooksApi.md#removewebhook) | **DELETE** /api/2.0/settings/webhook/{id} | Remove a webhook
[**retryWebhook**](SettingsWebhooksApi.md#retrywebhook) | **PUT** /api/2.0/settings/webhook/{id}/retry | Retry a webhook delivery
[**retryWebhooks**](SettingsWebhooksApi.md#retrywebhooks) | **PUT** /api/2.0/settings/webhook/retry | Retry webhook deliveries
[**updateWebhook**](SettingsWebhooksApi.md#updatewebhook) | **PUT** /api/2.0/settings/webhook | Update a webhook


# **createWebhook**
```swift
    open class func createWebhook(createWebhooksConfigRequestDto: CreateWebhooksConfigRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> WebhooksConfigWrapper
```

Creates a webhook subscription of the portal. The portal then posts a signed JSON payload to `uri` when a  subscribed event happens. Any signed-in user can call it, except a guest. A guest gets 403. If the portal  restricts the developer tools, only DocSpace admins can call it. Other callers then get 403. The call changes  data. A repeated call with the same `name` and `uri` returns 400. The response never contains the secret key.  Before saving, the call sends a HEAD request to `uri` and does not follow redirects. If you leave out `ssl`, it  is `true` for an `https` address and `false` for an `http` one. If `triggers` is 0, the subscription gets every  event that the role of its creator allows. To find the triggers your role allows, use  `GET api/2.0/settings/webhook/triggers`. A subscription delivers only while it is on, and only events that its  creator can see. The call returns 400 if `name` or `uri` is empty, a value is too long, or `uri` is not allowed.  It also returns 400 if `uri` answers the HEAD request with an error code. It also returns 400 if `secretKey`  breaks the password rules or your role does not allow a trigger. For user or group events, `targetId` must name  a user or group that you can see. If it does not, the call returns 400.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/create-webhook/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **createWebhooksConfigRequestDto** | [**CreateWebhooksConfigRequestDto**](CreateWebhooksConfigRequestDto.md) |  | [optional] 

### Return type

[**WebhooksConfigWrapper**](WebhooksConfigWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let createWebhooksConfigRequestDto = CreateWebhooksConfigRequestDto(name: "name_example", uri: "uri_example", secretKey: "secretKey_example", enabled: true, ssl: true, triggers: WebhookTrigger(), targetId: "targetId_example") // CreateWebhooksConfigRequestDto |  (optional)

// Create a webhook
do {
    let response = try await SettingsWebhooksApi.createWebhook(createWebhooksConfigRequestDto: createWebhooksConfigRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **enableWebhook**
```swift
    open class func enableWebhook(updateWebhooksConfigRequestDto: UpdateWebhooksConfigRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> WebhooksConfigWrapper
```

Turns a webhook subscription on or off and keeps its other parameters. The call reads only `id` and `enabled`  from the body. The schema still requires `name` and `uri`, but the call ignores their values. To change other  fields, use `PUT api/2.0/settings/webhook`. Any signed-in user can call it, except a guest. A guest gets 403.  The portal owner and DocSpace admins can switch any subscription. Other users can switch only the subscriptions  they created and get 403 for others. If the portal restricts the developer tools, users who are not DocSpace  admins get 403 too. The call changes data. You can repeat it with the same body. If no subscription has this  `id`, the call returns 404 before the access check. Turning a subscription off checks nothing. Turning it on  checks the stored values again. The call sends a HEAD request to the stored address. It checks the stored secret  against the current password rules. It checks the stored triggers against the current role of the subscription's  creator. If any of these checks fails, the call returns 400. So you cannot turn on a subscription whose address  no longer answers. A deleted `targetId` is not checked. Update the subscription first.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/enable-webhook/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **updateWebhooksConfigRequestDto** | [**UpdateWebhooksConfigRequestDto**](UpdateWebhooksConfigRequestDto.md) |  | [optional] 

### Return type

[**WebhooksConfigWrapper**](WebhooksConfigWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let updateWebhooksConfigRequestDto = UpdateWebhooksConfigRequestDto(name: "name_example", uri: "uri_example", secretKey: "secretKey_example", enabled: true, ssl: true, triggers: WebhookTrigger(), targetId: "targetId_example", id: 123) // UpdateWebhooksConfigRequestDto |  (optional)

// Switch a webhook on or off
do {
    let response = try await SettingsWebhooksApi.enableWebhook(updateWebhooksConfigRequestDto: updateWebhooksConfigRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getTenantWebhooks**
```swift
    open class func getTenantWebhooks(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> WebhooksConfigWithStatusArrayWrapper
```

Returns the webhook subscriptions of the portal, each with the outcome of its last delivery. Any signed-in  user can call it, except a guest. A guest gets 403. If the portal restricts the developer tools, only DocSpace  admins can call it. Other callers then get 403. To read this setting, use  `GET api/2.0/settings/devtoolsaccess`. The portal owner and DocSpace admins see every subscription. Other  users see only the subscriptions they created. The call is read-only. The response never contains the secret  key. The list has no paging and no fixed order. An empty list means that the caller has no subscriptions. To  create a subscription, use `POST api/2.0/settings/webhook`. To read single deliveries, use  `GET api/2.0/settings/webhooks/log`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-tenant-webhooks/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**WebhooksConfigWithStatusArrayWrapper**](WebhooksConfigWithStatusArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get the portal webhooks
do {
    let response = try await SettingsWebhooksApi.getTenantWebhooks()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getWebhookTriggers**
```swift
    open class func getWebhookTriggers(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> WebhookTriggerArrayWrapper
```

Returns the events that a webhook subscription can listen to. Any signed-in user can call it, including a guest.  The developer tools restriction does not apply here. The call is read-only. The list is the same for every  portal and has no paging. It shows user, group, file, folder, room, form, agent, skill set, and knowledge base  events, in this order. To build `triggers`, add the `id` values of the wanted events. The entry `*` has the  value 0 and means every event that the role of the creator allows. Use it alone. The `available` field shows  whether your role can subscribe to the event. The list also includes the events that your role cannot use. The  portal refuses such an event when you create or change a subscription.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-webhook-triggers/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**WebhookTriggerArrayWrapper**](WebhookTriggerArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get the webhook triggers
do {
    let response = try await SettingsWebhooksApi.getWebhookTriggers()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getWebhooksLogs**
```swift
    open class func getWebhooksLogs(deliveryFrom: Date? = nil, deliveryTo: Date? = nil, hookUri: String? = nil, configId: Int? = nil, eventId: Int? = nil, groupStatus: WebhookGroupStatus? = nil, userId: UUID? = nil, trigger: WebhookTrigger? = nil, count: Int? = nil, startIndex: Int? = nil, fields: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> WebhooksLogArrayWrapper
```

Returns the delivery log of the portal webhooks, newest first. Each record is one delivery of an event.  Automatic retries update the same record. A manual retry adds a new record with the same `eventId`. Any  signed-in user can call it, except a guest. A guest gets 403. If the portal restricts the developer tools,  only DocSpace admins can call it. Other callers then get 403. Users who are not DocSpace admins see only the  deliveries of their own subscriptions. For them, the call replaces `userId` with their own ID. The call is  read-only. The call pages with `startIndex` and `count`, up to 100 records a page. The response gives the  number of matching records in `total`. All filters combine with AND. A `groupStatus` or `trigger` of 0 means  no filter. To get every record of one event, filter by its `eventId`. With the `id` of a manual retry record  as `eventId`, the call returns only that record. If `count` is out of its range, the call returns 400.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-webhooks-logs/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **deliveryFrom** | **Date** | The earliest delivery moment a record may carry. Records of attempts still on their way have no delivery  moment yet and fall outside any bound set here. | [optional] 
 **deliveryTo** | **Date** | The latest delivery moment a record may carry. All the filters combine with AND, so it narrows whatever the  other ones already kept. | [optional] 
 **hookUri** | **String** | The subscription target address, matched in full rather than as a prefix. Filtering by `configId` is the  reliable way to pick one subscription, since several may share an address. | [optional] 
 **configId** | **Int** | The subscription whose deliveries are kept, by the `id` that `GET api/2.0/settings/webhook` reports. | [optional] 
 **eventId** | **Int** | One event, by the `eventId` of its delivery records, which is also the `event.id` the receiver got. | [optional] 
 **groupStatus** | [**WebhookGroupStatus**](.md) | The classes of answered status to keep, as a bitmask; 0 keeps every record whatever the target answered. | [optional] 
 **userId** | **UUID** | The member whose subscriptions the records belong to, by portal user ID - who created the subscription, not  who caused the event. For a caller who is not a DocSpace administrator it is overwritten with the caller own  ID, so such a caller never sees another member deliveries whatever is sent here. | [optional] 
 **trigger** | [**WebhookTrigger**](.md) | The single event kind to keep; 0 keeps every kind. It names one trigger rather than a mask of several, unlike  the `triggers` a subscription is created with. | [optional] 
 **count** | **Int** | How many records one page may hold. The maximum is also the default, so a client that wants shorter pages has  to ask for them; the number of records matching the filter comes back as `total` beside the page. | [optional] 
 **startIndex** | **Int** | How many matching records to skip before the page begins, counting from the newest. Advance it by `count` to  walk back through the log. | [optional] 
 **fields** | **String** | A comma-separated list of the response fields to return. | [optional]

### Return type

[**WebhooksLogArrayWrapper**](WebhooksLogArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let deliveryFrom = Date() // Date | The earliest delivery moment a record may carry. Records of attempts still on their way have no delivery  moment yet and fall outside any bound set here. (optional)
let deliveryTo = Date() // Date | The latest delivery moment a record may carry. All the filters combine with AND, so it narrows whatever the  other ones already kept. (optional)
let hookUri = "hookUri_example" // String | The subscription target address, matched in full rather than as a prefix. Filtering by `configId` is the  reliable way to pick one subscription, since several may share an address. (optional)
let configId = 987 // Int | The subscription whose deliveries are kept, by the `id` that `GET api/2.0/settings/webhook` reports. (optional)
let eventId = 987 // Int | One event, by the `eventId` of its delivery records, which is also the `event.id` the receiver got. (optional)
let groupStatus = WebhookGroupStatus() // WebhookGroupStatus | The classes of answered status to keep, as a bitmask; 0 keeps every record whatever the target answered. (optional)
let userId = 987 // UUID | The member whose subscriptions the records belong to, by portal user ID - who created the subscription, not  who caused the event. For a caller who is not a DocSpace administrator it is overwritten with the caller own  ID, so such a caller never sees another member deliveries whatever is sent here. (optional)
let trigger = WebhookTrigger() // WebhookTrigger | The single event kind to keep; 0 keeps every kind. It names one trigger rather than a mask of several, unlike  the `triggers` a subscription is created with. (optional)
let count = 987 // Int | How many records one page may hold. The maximum is also the default, so a client that wants shorter pages has  to ask for them; the number of records matching the filter comes back as `total` beside the page. (optional)
let startIndex = 987 // Int | How many matching records to skip before the page begins, counting from the newest. Advance it by `count` to  walk back through the log. (optional)

// Get the webhook delivery log
do {
    let response = try await SettingsWebhooksApi.getWebhooksLogs(deliveryFrom: deliveryFrom, deliveryTo: deliveryTo, hookUri: hookUri, configId: configId, eventId: eventId, groupStatus: groupStatus, userId: userId, trigger: trigger, count: count, startIndex: startIndex)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **removeWebhook**
```swift
    open class func removeWebhook(id: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> WebhooksConfigWrapper
```

Deletes a webhook subscription of the portal by its `id`. The portal then stops queueing its events. Any  signed-in user can call it, except a guest. A guest gets 403. The portal owner and DocSpace admins can delete  any subscription. Other users can delete only the subscriptions they created and get 403 for others. If the  portal restricts the developer tools, users who are not DocSpace admins get 403 too. The call cannot be  undone. A repeated call returns 404. The response returns the subscription as it was before the deletion,  without the secret key. To restore a subscription, create it again with `POST api/2.0/settings/webhook`. It  then gets a new `id`, and you must send the secret key again. To pause deliveries and keep the settings, use  `PUT api/2.0/settings/webhook/enable`. If no subscription has this `id`, the call returns 404.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/remove-webhook/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **Int** | The identifier of the object the operation acts on, as the listing operation of that kind of object reports  it. It has to match the shape the route declares - a GUID where the route is typed as one - since a value of  another shape does not match the route at all and is answered as not found. | 

### Return type

[**WebhooksConfigWrapper**](WebhooksConfigWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let id = 987 // Int | The identifier of the object the operation acts on, as the listing operation of that kind of object reports  it. It has to match the shape the route declares - a GUID where the route is typed as one - since a value of  another shape does not match the route at all and is answered as not found.

// Remove a webhook
do {
    let response = try await SettingsWebhooksApi.removeWebhook(id: id)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **retryWebhook**
```swift
    open class func retryWebhook(id: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> WebhooksLogWrapper
```

Sends one past webhook delivery again. The path `id` is a delivery record from  `GET api/2.0/settings/webhooks/log`, not a subscription. Any signed-in user can call it, except a guest. A  guest gets 403. The portal owner and DocSpace admins can retry any delivery. Other users can retry only  deliveries of their own subscriptions and get 403 for others. If the portal restricts the developer tools,  users who are not DocSpace admins get 403 too. The call queues work. It returns a new delivery record with its  own `id`, the old `eventId`, and the caller in `retriedBy`. The old record keeps its outcome. Each call queues  a new delivery and stops the deliveries queued earlier for the event. The receiver gets the same event ID in a  body that the portal signs again. To learn the outcome, poll `GET api/2.0/settings/webhooks/log` with  `eventId` set to the returned `id`. Repeat it until `nextAttemptOn` is empty. Then a set `delivery` means  success, and an empty one means that the portal gave up. On the default schedule, the portal tries six more  times over about 18 hours. The call is rate limited. More calls return 429. If `id` is 0, the call  returns 400. If no delivery record has this `id`, the call returns 404. It returns 409 and queues nothing for  an event being sent now, a disabled subscription, or an outdated record.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/retry-webhook/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **Int** | The identifier of the object the operation acts on, as the listing operation of that kind of object reports  it. It has to match the shape the route declares - a GUID where the route is typed as one - since a value of  another shape does not match the route at all and is answered as not found. | 

### Return type

[**WebhooksLogWrapper**](WebhooksLogWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let id = 987 // Int | The identifier of the object the operation acts on, as the listing operation of that kind of object reports  it. It has to match the shape the route declares - a GUID where the route is typed as one - since a value of  another shape does not match the route at all and is answered as not found.

// Retry a webhook delivery
do {
    let response = try await SettingsWebhooksApi.retryWebhook(id: id)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **retryWebhooks**
```swift
    open class func retryWebhooks(webhookRetryRequestDto: WebhookRetryRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> WebhooksLogArrayWrapper
```

Sends several past webhook deliveries again. The body lists delivery records from  `GET api/2.0/settings/webhooks/log` in `ids`. Any signed-in user can call it, except a guest. A guest  gets 403. If the portal restricts the developer tools, only DocSpace admins can call it. Other callers then  get 403. The call queues work. For each record, it queues a new delivery of the same event and returns the new  record. Each new record has its own `id`, the old `eventId`, and the caller in `retriedBy`. Each call also  stops the deliveries queued earlier for these events. The call retries each event once and skips other records  of the same event. It also skips unknown records and records that it cannot queue now. Users who are not  DocSpace admins can retry only records of their own subscriptions. The call skips other records for them. So  compare the response with `ids`. An empty `ids` queues nothing. Each receiver gets the same event ID in a body  that the portal signs again. To learn the outcome, poll `GET api/2.0/settings/webhooks/log` with `eventId` set  to each returned `id`. Repeat it until `nextAttemptOn` is empty. Then a set `delivery` means success, and an  empty one means that the portal gave up. The call is rate limited. More calls return 429. If `ids` has more  than 100 records, the call returns 400. To learn why the call skipped a record, use  `PUT api/2.0/settings/webhook/{id}/retry`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/retry-webhooks/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **webhookRetryRequestDto** | [**WebhookRetryRequestDto**](WebhookRetryRequestDto.md) |  | [optional] 

### Return type

[**WebhooksLogArrayWrapper**](WebhooksLogArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let webhookRetryRequestDto = WebhookRetryRequestDto(ids: [123]) // WebhookRetryRequestDto |  (optional)

// Retry webhook deliveries
do {
    let response = try await SettingsWebhooksApi.retryWebhooks(webhookRetryRequestDto: webhookRetryRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateWebhook**
```swift
    open class func updateWebhook(updateWebhooksConfigRequestDto: UpdateWebhooksConfigRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> WebhooksConfigWrapper
```

Changes all parameters of a webhook subscription that the body names by `id`. The call overwrites every stored  field with the body. So a left-out `enabled`, `triggers`, or `targetId` becomes `false`, 0, or empty. First  read the current values with `GET api/2.0/settings/webhook`. Then send back the values that must stay. Two  fields are exceptions. An empty `secretKey` keeps the stored secret. A left-out `ssl` keeps the stored  setting. So pass `ssl` when you move the target between `http` and `https`. Any signed-in user can call it,  except a guest. A guest gets 403. The portal owner and DocSpace admins can change any subscription. Other  users can change only the subscriptions they created and get 403 for others. If the portal restricts the  developer tools, users who are not DocSpace admins get 403 too. The call changes data. You can repeat it with  the same body. A missing `name` or `uri` returns 400 before any other check. If no subscription has this `id`,  the call returns 404 before the access check. Then the call checks the body as `POST api/2.0/settings/webhook`  does. It checks the triggers against the role of the subscription's creator, not of the caller. If a check  fails, the call returns 400. To turn a subscription on or off only, use `PUT api/2.0/settings/webhook/enable`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/update-webhook/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **updateWebhooksConfigRequestDto** | [**UpdateWebhooksConfigRequestDto**](UpdateWebhooksConfigRequestDto.md) |  | [optional] 

### Return type

[**WebhooksConfigWrapper**](WebhooksConfigWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let updateWebhooksConfigRequestDto = UpdateWebhooksConfigRequestDto(name: "name_example", uri: "uri_example", secretKey: "secretKey_example", enabled: true, ssl: true, triggers: WebhookTrigger(), targetId: "targetId_example", id: 123) // UpdateWebhooksConfigRequestDto |  (optional)

// Update a webhook
do {
    let response = try await SettingsWebhooksApi.updateWebhook(updateWebhooksConfigRequestDto: updateWebhooksConfigRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

