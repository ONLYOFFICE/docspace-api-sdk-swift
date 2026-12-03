# SecurityAuditTrailDataApi

All URIs are relative to *https://your-docspace.onlyoffice.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**createAuditTrailReport**](SecurityAuditTrailDataApi.md#createaudittrailreport) | **POST** /api/2.0/security/audit/events/report | Start audit trail report
[**getAuditEventsByFilter**](SecurityAuditTrailDataApi.md#getauditeventsbyfilter) | **GET** /api/2.0/security/audit/events/filter | Get filtered audit events
[**getAuditSettings**](SecurityAuditTrailDataApi.md#getauditsettings) | **GET** /api/2.0/security/audit/settings/lifetime | Get audit lifetime settings
[**getAuditTrailMappers**](SecurityAuditTrailDataApi.md#getaudittrailmappers) | **GET** /api/2.0/security/audit/mappers | Get audit trail mappers
[**getAuditTrailReport**](SecurityAuditTrailDataApi.md#getaudittrailreport) | **GET** /api/2.0/security/audit/events/report | Get audit trail report status
[**getAuditTrailTypes**](SecurityAuditTrailDataApi.md#getaudittrailtypes) | **GET** /api/2.0/security/audit/types | Get audit trail types
[**getLastAuditEvents**](SecurityAuditTrailDataApi.md#getlastauditevents) | **GET** /api/2.0/security/audit/events/last | Get recent audit events
[**setAuditSettings**](SecurityAuditTrailDataApi.md#setauditsettings) | **POST** /api/2.0/security/audit/settings/lifetime | Set audit lifetime settings
[**terminateAuditTrailReport**](SecurityAuditTrailDataApi.md#terminateaudittrailreport) | **DELETE** /api/2.0/security/audit/events/report | Terminate audit trail report


# **createAuditTrailReport**
```swift
    open class func createAuditTrailReport(format: AuditReportFormat? = nil, from: Date? = nil, to: Date? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DocumentBuilderTaskWrapper
```

Starts a background job that builds an audit trail report of the portal, and returns the job state. Requires  the EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get 403. In  a cloud installation, the call returns 402 if the pricing plan has no audit option. It also returns 402 if the  login history and audit trail section is turned off. Without `from` and `to`, the report covers the audit trail  lifetime of `GET api/2.0/security/audit/settings/lifetime`, up to now. The  call moves an earlier `from` to the start of the lifetime and a future `to` to now. It ignores the other  filters of `GET api/2.0/security/audit/events/filter`. The call queues work. Repeat  `GET api/2.0/security/audit/events/report` until `isCompleted` is true. The portal saves the file in the  caller's My documents section. An XLSX report keeps at most 200,000 of the most recent events by default, and  fewer for long events. Its header says how many events it left out. A CSV report has every event of the  period. If a CSV file is too large for the editor, `resultFileUrl` downloads it instead of opening it. Each  caller has one job per report kind. While the job runs, a repeated call returns that job and starts no second  one. After the job ends, a repeated call builds a new file. To cancel the job, use  `DELETE api/2.0/security/audit/events/report`. The call returns 400 if the period ends before it starts or  lies entirely outside the lifetime.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/create-audit-trail-report/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **format** | [**AuditReportFormat**](.md) | The format the report file is written in: a spreadsheet workbook, which is the default, or a comma-separated  text file. | [optional] 
 **from** | **Date** | The earliest moment a reported event may have been recorded at, read as a UTC instant. | [optional] 
 **to** | **Date** | The latest moment a reported event may have been recorded at, read as a UTC instant in the same way as `from`. | [optional] 

### Return type

[**DocumentBuilderTaskWrapper**](DocumentBuilderTaskWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let format = AuditReportFormat() // AuditReportFormat | The format the report file is written in: a spreadsheet workbook, which is the default, or a comma-separated  text file. (optional)
let from = Date() // Date | The earliest moment a reported event may have been recorded at, read as a UTC instant. (optional)
let to = Date() // Date | The latest moment a reported event may have been recorded at, read as a UTC instant in the same way as `from`. (optional)

// Start audit trail report
do {
    let response = try await SecurityAuditTrailDataApi.createAuditTrailReport(format: format, from: from, to: to)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getAuditEventsByFilter**
```swift
    open class func getAuditEventsByFilter(userId: UUID? = nil, moduleType: LocationType? = nil, actionType: ActionType? = nil, action: MessageAction? = nil, entryType: EntryType? = nil, target: String? = nil, from: Date? = nil, to: Date? = nil, count: Int? = nil, startIndex: Int? = nil, fields: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AuditEventArrayWrapper
```

Returns the audit events of the portal that match the query filters, newest first. You can filter by user,  module, action, action type, entry type, target, and period. An omitted filter matches everything. Requires  the EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get 403.  Without the audit option of the pricing plan, the call ignores the filters. It then returns the 20 most  recent events. In a cloud installation, the call returns 402 if the login history and audit trail section is turned  off. The call is read-only. To get the filter values, use `GET api/2.0/security/audit/types` and  `GET api/2.0/security/audit/mappers`. If `action` is set, the call matches only that action and ignores  `moduleType` and `actionType`. With `action`, the call matches `target` exactly. With `entryType`, it keeps  the events whose `target` contains the value. It ignores `entryType` without `target`, and `target` without  `action` or `entryType`. The call applies the filters first and the page  window after them. So a full page means more matching events may exist, and there is no total count. The audit  trail lifetime does not limit this call. Without `from`, it returns events back to the oldest one the portal  stores. The call returns 400 for a parameter of the wrong type, a `count` out of range, or an invalid date.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-audit-events-by-filter/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **userId** | **UUID** | The user who performed the action, given by portal user ID. Leave it at the empty GUID to keep the events of  every user. | [optional] 
 **moduleType** | [**LocationType**](.md) | The module the recorded action belongs to, spelled as `GET api/2.0/security/audit/types` lists it under  `moduleTypes`. `GET api/2.0/security/audit/mappers` shows which module records which action. The default  value keeps every module. | [optional] 
 **actionType** | [**ActionType**](.md) | The kind of change the action made, spelled as `GET api/2.0/security/audit/types` lists it under  `actionTypes`. The default value keeps every kind. | [optional] 
 **action** | [**MessageAction**](.md) | The exact action recorded, spelled as the `messageAction` of `GET api/2.0/security/audit/mappers`. Naming  one narrows the answer to that single action and overrides `moduleType` and `actionType`, which stop  narrowing anything once it is set. | [optional] 
 **entryType** | [**EntryType**](.md) | The kind of object the action was performed on, spelled as `GET api/2.0/security/audit/types` lists it under  `entryTypes`. Pair it with `target` to filter by object without pinning a single action. | [optional] 
 **target** | **String** | The object the action was performed on, as the audit trail recorded it - a file name, a user account, a room  title. It is matched in full and exactly as stored, so it narrows the answer only when `action` or  `entryType` is set as well. | [optional] 
 **from** | **Date** | The earliest moment an event may have been recorded at, read as a UTC instant. The `date` of the events that  come back is in the portal time zone instead, so the two do not line up on a portal that is not on UTC. | [optional] 
 **to** | **Date** | The latest moment an event may have been recorded at, read as a UTC instant in the same way as `from`. | [optional] 
 **count** | **Int** | How many events one page may hold. The maximum is also the default, so a client that wants shorter pages has  to ask for them; a full page means there may be further matches beyond it. | [optional] 
 **startIndex** | **Int** | How many matching events to skip before the page begins, counting from the newest. Advance it by `count` to  walk backwards through the trail. | [optional] 
 **fields** | **String** | A comma-separated list of the response fields to return. | [optional]

### Return type

[**AuditEventArrayWrapper**](AuditEventArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let userId = 987 // UUID | The user who performed the action, given by portal user ID. Leave it at the empty GUID to keep the events of  every user. (optional)
let moduleType = LocationType() // LocationType | The module the recorded action belongs to, spelled as `GET api/2.0/security/audit/types` lists it under  `moduleTypes`. `GET api/2.0/security/audit/mappers` shows which module records which action. The default  value keeps every module. (optional)
let actionType = ActionType() // ActionType | The kind of change the action made, spelled as `GET api/2.0/security/audit/types` lists it under  `actionTypes`. The default value keeps every kind. (optional)
let action = MessageAction() // MessageAction | The exact action recorded, spelled as the `messageAction` of `GET api/2.0/security/audit/mappers`. Naming  one narrows the answer to that single action and overrides `moduleType` and `actionType`, which stop  narrowing anything once it is set. (optional)
let entryType = EntryType() // EntryType | The kind of object the action was performed on, spelled as `GET api/2.0/security/audit/types` lists it under  `entryTypes`. Pair it with `target` to filter by object without pinning a single action. (optional)
let target = "target_example" // String | The object the action was performed on, as the audit trail recorded it - a file name, a user account, a room  title. It is matched in full and exactly as stored, so it narrows the answer only when `action` or  `entryType` is set as well. (optional)
let from = Date() // Date | The earliest moment an event may have been recorded at, read as a UTC instant. The `date` of the events that  come back is in the portal time zone instead, so the two do not line up on a portal that is not on UTC. (optional)
let to = Date() // Date | The latest moment an event may have been recorded at, read as a UTC instant in the same way as `from`. (optional)
let count = 987 // Int | How many events one page may hold. The maximum is also the default, so a client that wants shorter pages has  to ask for them; a full page means there may be further matches beyond it. (optional)
let startIndex = 987 // Int | How many matching events to skip before the page begins, counting from the newest. Advance it by `count` to  walk backwards through the trail. (optional)

// Get filtered audit events
do {
    let response = try await SecurityAuditTrailDataApi.getAuditEventsByFilter(userId: userId, moduleType: moduleType, actionType: actionType, action: action, entryType: entryType, target: target, from: from, to: to, count: count, startIndex: startIndex)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getAuditSettings**
```swift
    open class func getAuditSettings(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TenantAuditSettingsWrapper
```

Returns the lifetimes of the login history and the audit trail, in days. The portal deletes login events older  than the login history lifetime. Requires the EditPortalSettings permission, which the portal owner and  DocSpace admins have. Other callers get 403. In a cloud installation, the call returns 402 if the login history  and audit trail section is turned off. The call does not need the audit option of the pricing plan. The call  is read-only. The audit trail lifetime sets how far `GET api/2.0/security/audit/events/last` and the audit  trail report look back. The login history lifetime does the same for the login history report. The audit  trail lifetime deletes no events and does not limit `GET api/2.0/security/audit/events/filter`. The  installation decides how long it stores audit events. To change the lifetimes, use  `POST api/2.0/security/audit/settings/lifetime`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-audit-settings/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**TenantAuditSettingsWrapper**](TenantAuditSettingsWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get audit lifetime settings
do {
    let response = try await SecurityAuditTrailDataApi.getAuditSettings()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getAuditTrailMappers**
```swift
    open class func getAuditTrailMappers(productType: ProductType? = nil, moduleType: LocationType? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AuditTrailProductArrayWrapper
```

Returns the audit actions as a tree of products, their modules, and the actions each module records. Pass  `productType` to keep one product, and `moduleType` to keep one module in each product. Omit both to get the  whole tree. Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have. Other  callers get 403. The call needs neither the audit option of the pricing plan nor the login history and audit  trail section. The call is read-only. Each action has `messageAction`, the value of the `action` filter of  `GET api/2.0/security/audit/events/filter`. Its `actionType` and `entity` are the values of the `actionType`  and `entryType` filters there. If no product matches `productType`, the call returns an empty list, not an  error. If no module matches `moduleType`, the call returns the products with empty module lists. For flat  lists of the same names, use `GET api/2.0/security/audit/types`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-audit-trail-mappers/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **productType** | [**ProductType**](.md) | The product to keep, spelled as `GET api/2.0/security/audit/types` lists it under `productTypes`. Omitting  it keeps every product; a value no product matches yields an empty list rather than an error. | [optional] 
 **moduleType** | [**LocationType**](.md) | The module to keep inside the products that survive `productType`, spelled as  `GET api/2.0/security/audit/types` lists it under `moduleTypes`. Omitting it keeps every module of those  products. | [optional] 

### Return type

[**AuditTrailProductArrayWrapper**](AuditTrailProductArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let productType = ProductType() // ProductType | The product to keep, spelled as `GET api/2.0/security/audit/types` lists it under `productTypes`. Omitting  it keeps every product; a value no product matches yields an empty list rather than an error. (optional)
let moduleType = LocationType() // LocationType | The module to keep inside the products that survive `productType`, spelled as  `GET api/2.0/security/audit/types` lists it under `moduleTypes`. Omitting it keeps every module of those  products. (optional)

// Get audit trail mappers
do {
    let response = try await SecurityAuditTrailDataApi.getAuditTrailMappers(productType: productType, moduleType: moduleType)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getAuditTrailReport**
```swift
    open class func getAuditTrailReport(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DocumentBuilderTaskWrapper
```

Returns the state of the caller's audit trail report job. This is the call to poll after  `POST api/2.0/security/audit/events/report`. Repeat it until `isCompleted` is true. Requires the  EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get 403. In a  cloud installation, the call returns 402 if the pricing plan has no audit option. It also returns 402 if the  login history and audit trail section is turned off. The call is read-only and shows only the caller's own  job, never the report of another admin. The login history report has its own status call,  `GET api/2.0/security/audit/login/report`. An empty answer means the caller has no audit trail report job.  After a failed build, `error` holds the failure message. After a successful build, `resultFileId`,  `resultFileName`, and `resultFileUrl` describe the file. The portal saves the file in the caller's My  documents section. After the next report of this kind starts, the call no longer shows the finished job.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-audit-trail-report/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**DocumentBuilderTaskWrapper**](DocumentBuilderTaskWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get audit trail report status
do {
    let response = try await SecurityAuditTrailDataApi.getAuditTrailReport()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getAuditTrailTypes**
```swift
    open class func getAuditTrailTypes(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AuditTrailTypesWrapper
```

Returns the names that the audit filters accept, as five flat lists. The lists are `actions`, `actionTypes`,  `productTypes`, `moduleTypes`, and `entryTypes`. Requires the EditPortalSettings permission, which the portal  owner and DocSpace admins have. Other callers get 403. The call needs neither the audit option of the pricing  plan nor the login history and audit trail section. The call is read-only and takes no parameters. The names  change only with the portal version, so you can read them once and reuse them. Send them as the filter values  of `GET api/2.0/security/audit/events/filter` and `GET api/2.0/security/audit/login/filter`. To see which  module records which action, use `GET api/2.0/security/audit/mappers`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-audit-trail-types/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**AuditTrailTypesWrapper**](AuditTrailTypesWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get audit trail types
do {
    let response = try await SecurityAuditTrailDataApi.getAuditTrailTypes()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getLastAuditEvents**
```swift
    open class func getLastAuditEvents(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AuditEventArrayWrapper
```

Returns the 20 most recent audit events of the portal, newest first. Audit events record what members created,  changed, deleted, shared, or set. Requires the EditPortalSettings permission, which the portal owner and  DocSpace admins have. Other callers get 403. In a cloud installation, the call returns 402 if the login  history and audit trail section is turned off. The call is read-only. It looks back  only as far as the audit trail lifetime of `GET api/2.0/security/audit/settings/lifetime`. In `actionText`,  the call cuts every inserted value to 50 characters. An empty list means the portal recorded no audit events  in that period. To filter by user, module, action, or period, use `GET api/2.0/security/audit/events/filter`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-last-audit-events/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**AuditEventArrayWrapper**](AuditEventArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get recent audit events
do {
    let response = try await SecurityAuditTrailDataApi.getLastAuditEvents()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **setAuditSettings**
```swift
    open class func setAuditSettings(tenantAuditSettingsRequestDto: TenantAuditSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TenantAuditSettingsWrapper
```

Sets the lifetimes of the login history and the audit trail, in days, and returns the stored values.  Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers  get 403. In a cloud installation, the call returns 402 if the pricing plan has no audit option. It also  returns 402 if the login history and audit trail section is turned off. The call changes data and replaces  both values. So send both in `settings`, with the current value for the one that stays. To read the current  values, use `GET api/2.0/security/audit/settings/lifetime`. You can repeat the call with the same body. The  change takes effect immediately for `GET api/2.0/security/audit/events/last` and for both reports. A shorter  login history lifetime lets the daily cleanup permanently delete older login events. A shorter audit trail  lifetime deletes nothing. Older audit events stay in `GET api/2.0/security/audit/events/filter`. They return  to the recent events and the report when the lifetime grows. The call  returns 400 if the body has no `settings` or a lifetime is outside 1 to 180 days. It then saves neither value.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/set-audit-settings/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **tenantAuditSettingsRequestDto** | [**TenantAuditSettingsRequestDto**](TenantAuditSettingsRequestDto.md) |  | [optional] 

### Return type

[**TenantAuditSettingsWrapper**](TenantAuditSettingsWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let tenantAuditSettingsRequestDto = TenantAuditSettingsRequestDto(settings: SetAuditLifetimeSettingsRequest(loginHistoryLifeTime: 123, auditTrailLifeTime: 123, lastModified: Date())) // TenantAuditSettingsRequestDto |  (optional)

// Set audit lifetime settings
do {
    let response = try await SecurityAuditTrailDataApi.setAuditSettings(tenantAuditSettingsRequestDto: tenantAuditSettingsRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **terminateAuditTrailReport**
```swift
    open class func terminateAuditTrailReport(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse)
```

Cancels the caller's audit trail report job and removes it from the queue. Requires the EditPortalSettings  permission, which the portal owner and DocSpace admins have. Other callers get 403. In a cloud installation,  the call returns 402 if the pricing plan has no audit option. It also returns 402 if the login history and  audit trail section is turned off. The call queues the cancellation for the service that builds reports. So a  200 response means that the service got the request, not that the job has stopped. To check, repeat  `GET api/2.0/security/audit/events/report` until it returns an empty answer. The call affects only the  caller's own audit trail report. To cancel the login history report, use  `DELETE api/2.0/security/audit/login/report`. You can repeat the call, and a call with no running job is not  an error. A job cancelled before it saved the file leaves nothing in My documents. To build the report again,  use `POST api/2.0/security/audit/events/report`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/terminate-audit-trail-report/).

### Parameters
This endpoint does not need any parameter.

### Return type

Void (empty response body)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Terminate audit trail report
do {
    try await SecurityAuditTrailDataApi.terminateAuditTrailReport()
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

